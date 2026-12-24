// Worked answers for quiz 15: App lifecycle
//
// There is often more than one good answer. If the checks pass, yours is fine.

import QuizSupport // todo(), check() and expect()
import BackgroundTasks
import SwiftUI
import WidgetKit

// The routes a lessons:// link can ask for (lesson 187).
enum Route: Equatable {
    case home
    case color(String)
    case search(String)
}

// A widget entry (lesson 191).
struct CupEntry: TimelineEntry {
    let date: Date
    let cups: Int
}

// 1. A scene phase as a word: "active", "inactive" or "background".
// (Lesson 185)
func phaseName(_ phase: ScenePhase) -> String {
    switch phase {
    case .active: "active"
    case .inactive: "inactive"
    case .background: "background"
    @unknown default: "unknown"
    }
}

// 2. Is the scene on screen? It is when active or inactive. (Lesson 185)
func isOnScreen(_ phase: ScenePhase) -> Bool {
    phase != .background
}

// 3. Should the app save now? Yes when the scene moves into the background
// from another phase. (Lesson 185)
func shouldSave(from old: ScenePhase, to new: ScenePhase) -> Bool {
    new == .background && old != .background
}

// 4. A push token arrives as Data. Turn it into the hex string a server
// expects: two lowercase hex digits per byte. (Lesson 186)
func hexToken(_ token: Data) -> String {
    token.map { String(format: "%02x", $0) }.joined()
}

// 5. Turn a lessons:// URL into a Route: lessons://home (or no host) is
// .home, lessons://color/NAME is .color(NAME), and lessons://search?q=TEXT
// is .search(TEXT). Anything else, or another scheme, is nil. (Lesson 187)
func route(from url: URL) -> Route? {
    guard url.scheme == "lessons",
          let components = URLComponents(url: url, resolvingAgainstBaseURL: false)
    else { return nil }
    let parts = url.pathComponents.filter { $0 != "/" }
    switch components.host {
    case nil, "", "home":
        return .home
    case "color":
        return parts.first.map { .color($0) }
    case "search":
        return .search(components.queryItems?.first { $0.name == "q" }?.value ?? "")
    default:
        return nil
    }
}

// 6. The other way round: build the link for a search, with URLComponents
// so that spaces are encoded. (Lesson 187)
func searchLink(_ text: String) -> URL {
    var components = URLComponents()
    components.scheme = "lessons"
    components.host = "search"
    components.queryItems = [URLQueryItem(name: "q", value: text)]
    return components.url!
}

// 7. The recipe number in a universal link https://example.com/recipes/N,
// or nil for any other link. (Lesson 188)
func recipeID(from url: URL) -> Int? {
    guard url.scheme == "https", url.host == "example.com" else { return nil }
    let parts = url.pathComponents.filter { $0 != "/" }
    guard parts.count == 2, parts[0] == "recipes" else { return nil }
    return Int(parts[1])
}

// 8. Does a path match a pattern from apple-app-site-association? A
// pattern ending in "*" matches any path that starts with the rest of it;
// any other pattern must match exactly. (Lesson 188)
func matches(path: String, pattern: String) -> Bool {
    if pattern.hasSuffix("*") {
        return path.hasPrefix(String(pattern.dropLast()))
    }
    return path == pattern
}

// 9. The app ID in the association file: the team ID, a dot, then the
// bundle ID. (Lesson 188)
func appID(team: String, bundle: String) -> String {
    "\(team).\(bundle)"
}

// 10. A refresh request with the given identifier, to run no earlier than
// `minutes` after `now`. (Lesson 189)
func refreshRequest(id: String, minutes: Double, from now: Date) -> BGAppRefreshTaskRequest {
    let request = BGAppRefreshTaskRequest(identifier: id)
    request.earliestBeginDate = now.addingTimeInterval(minutes * 60)
    return request
}

// 11. Describe backgroundTimeRemaining: "unlimited" for
// Double.greatestFiniteMagnitude (what an app in the foreground gets),
// otherwise whole seconds such as "29s". (Lesson 189)
func timeLeftText(_ seconds: TimeInterval) -> String {
    seconds == .greatestFiniteMagnitude ? "unlimited" : "\(Int(seconds))s"
}

// 12. SceneStorage keeps only simple types. Store a list of open tabs as
// JSON Data. (Lesson 190)
func encodeTabs(_ tabs: [String]) -> Data {
    (try? JSONEncoder().encode(tabs)) ?? Data()
}

// 13. And read it back: an empty list when there is no data or it can't
// be decoded. (Lesson 190)
func decodeTabs(_ data: Data?) -> [String] {
    guard let data, let tabs = try? JSONDecoder().decode([String].self, from: data) else { return [] }
    return tabs
}

// 14. Timeline entries: `count` entries, one an hour from `start`, all
// with the same number of cups. (Lesson 191)
func hourlyEntries(start: Date, cups: Int, count: Int) -> [CupEntry] {
    (0..<count).map { CupEntry(date: start.addingTimeInterval(Double($0) * 3600), cups: cups) }
}

// 15. A timeline of those entries that asks for a new one after the last.
// (Lesson 191)
func timeline(_ entries: [CupEntry]) -> Timeline<CupEntry> {
    Timeline(entries: entries, policy: .atEnd)
}

// 16. The size this course previews each widget family at: small 170 x 170,
// medium 364 x 170, large 364 x 382, and .zero for anything else.
// (Lesson 191)
func previewSize(_ family: WidgetFamily) -> CGSize {
    switch family {
    case .systemSmall: CGSize(width: 170, height: 170)
    case .systemMedium: CGSize(width: 364, height: 170)
    case .systemLarge: CGSize(width: 364, height: 382)
    default: .zero
    }
}

// 17. The logic an "add coffee" intent's perform() would call: add the cups
// to the total, but never go above 20 or below 0. (Lesson 192)
func addCups(_ cups: Int, to total: Int) -> Int {
    min(max(total + cups, 0), 20)
}

// 18. An intent's title is a LocalizedStringResource. Turn one into a
// String with String(localized:). (Lesson 192)
func titleText(_ title: LocalizedStringResource) -> String {
    String(localized: title)
}
