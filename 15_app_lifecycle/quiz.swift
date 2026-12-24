// Quiz 15: App lifecycle (lessons 185-192)
//
// Replace each todo() with your own code, then run: ./quiz 15
// Check just one challenge, such as number 3: ./quiz 15 3
// Worked answers: quiz_answers.swift, next to this file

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
    todo()
}

// 2. Is the scene on screen? It is when active or inactive. (Lesson 185)
func isOnScreen(_ phase: ScenePhase) -> Bool {
    todo()
}

// 3. Should the app save now? Yes when the scene moves into the background
// from another phase. (Lesson 185)
func shouldSave(from old: ScenePhase, to new: ScenePhase) -> Bool {
    todo()
}

// 4. A push token arrives as Data. Turn it into the hex string a server
// expects: two lowercase hex digits per byte. (Lesson 186)
func hexToken(_ token: Data) -> String {
    todo()
}

// 5. Turn a lessons:// URL into a Route: lessons://home (or no host) is
// .home, lessons://color/NAME is .color(NAME), and lessons://search?q=TEXT
// is .search(TEXT). Anything else, or another scheme, is nil. (Lesson 187)
func route(from url: URL) -> Route? {
    todo()
}

// 6. The other way round: build the link for a search, with URLComponents
// so that spaces are encoded. (Lesson 187)
func searchLink(_ text: String) -> URL {
    todo()
}

// 7. The recipe number in a universal link https://example.com/recipes/N,
// or nil for any other link. (Lesson 188)
func recipeID(from url: URL) -> Int? {
    todo()
}

// 8. Does a path match a pattern from apple-app-site-association? A
// pattern ending in "*" matches any path that starts with the rest of it;
// any other pattern must match exactly. (Lesson 188)
func matches(path: String, pattern: String) -> Bool {
    todo()
}

// 9. The app ID in the association file: the team ID, a dot, then the
// bundle ID. (Lesson 188)
func appID(team: String, bundle: String) -> String {
    todo()
}

// 10. A refresh request with the given identifier, to run no earlier than
// `minutes` after `now`. (Lesson 189)
func refreshRequest(id: String, minutes: Double, from now: Date) -> BGAppRefreshTaskRequest {
    todo()
}

// 11. Describe backgroundTimeRemaining: "unlimited" for
// Double.greatestFiniteMagnitude (what an app in the foreground gets),
// otherwise whole seconds such as "29s". (Lesson 189)
func timeLeftText(_ seconds: TimeInterval) -> String {
    todo()
}

// 12. SceneStorage keeps only simple types. Store a list of open tabs as
// JSON Data. (Lesson 190)
func encodeTabs(_ tabs: [String]) -> Data {
    todo()
}

// 13. And read it back: an empty list when there is no data or it can't
// be decoded. (Lesson 190)
func decodeTabs(_ data: Data?) -> [String] {
    todo()
}

// 14. Timeline entries: `count` entries, one an hour from `start`, all
// with the same number of cups. (Lesson 191)
func hourlyEntries(start: Date, cups: Int, count: Int) -> [CupEntry] {
    todo()
}

// 15. A timeline of those entries that asks for a new one after the last.
// (Lesson 191)
func timeline(_ entries: [CupEntry]) -> Timeline<CupEntry> {
    todo()
}

// 16. The size this course previews each widget family at: small 170 x 170,
// medium 364 x 170, large 364 x 382, and .zero for anything else.
// (Lesson 191)
func previewSize(_ family: WidgetFamily) -> CGSize {
    todo()
}

// 17. The logic an "add coffee" intent's perform() would call: add the cups
// to the total, but never go above 20 or below 0. (Lesson 192)
func addCups(_ cups: Int, to total: Int) -> Int {
    todo()
}

// 18. An intent's title is a LocalizedStringResource. Turn one into a
// String with String(localized:). (Lesson 192)
func titleText(_ title: LocalizedStringResource) -> String {
    todo()
}

// ---------------------------------------------------------------------------
// The checks for your answers. There is nothing to change below.
// ---------------------------------------------------------------------------

check(1, "phaseName") {
    expect(phaseName(.active), "active")
    expect(phaseName(.inactive), "inactive")
    expect(phaseName(.background), "background")
}

check(2, "isOnScreen") {
    expect(isOnScreen(.active), true)
    expect(isOnScreen(.inactive), true)
    expect(isOnScreen(.background), false)
}

check(3, "shouldSave") {
    expect(shouldSave(from: .inactive, to: .background), true)
    expect(shouldSave(from: .active, to: .inactive), false)
    expect(shouldSave(from: .background, to: .background), false)
}

check(4, "hexToken") {
    expect(hexToken(Data([0x00, 0x0f, 0xab, 0xff])), "000fabff")
    expect(hexToken(Data()), "")
}

check(5, "route") {
    expect(route(from: URL(string: "lessons://home")!), .home)
    expect(route(from: URL(string: "lessons://")!), .home)
    expect(route(from: URL(string: "lessons://color/orange")!), .color("orange"))
    expect(route(from: URL(string: "lessons://search?q=swift%20ui")!), .search("swift ui"))
    expect(route(from: URL(string: "lessons://color")!), nil)
    expect(route(from: URL(string: "lessons://weather")!), nil)
    expect(route(from: URL(string: "https://example.com")!), nil)
}

check(6, "searchLink") {
    expect(searchLink("swift ui").absoluteString, "lessons://search?q=swift%20ui")
    expect(route(from: searchLink("maps")), .search("maps"))
}

check(7, "recipeID") {
    expect(recipeID(from: URL(string: "https://example.com/recipes/42")!), 42)
    expect(recipeID(from: URL(string: "https://example.com/recipes/soup")!), nil)
    expect(recipeID(from: URL(string: "https://example.com/account/42")!), nil)
    expect(recipeID(from: URL(string: "https://other.com/recipes/42")!), nil)
}

check(8, "matches") {
    expect(matches(path: "/recipes/42", pattern: "/recipes/*"), true)
    expect(matches(path: "/account/settings", pattern: "/recipes/*"), false)
    expect(matches(path: "/about", pattern: "/about"), true)
    expect(matches(path: "/about/team", pattern: "/about"), false)
}

check(9, "appID") {
    expect(appID(team: "ABCDE12345", bundle: "dev.example.App"), "ABCDE12345.dev.example.App")
}

check(10, "refreshRequest") {
    let now = Date(timeIntervalSince1970: 1_000_000)
    let request = refreshRequest(id: "dev.lessons.refresh", minutes: 30, from: now)
    expect(request.identifier, "dev.lessons.refresh")
    expect(request.earliestBeginDate, Date(timeIntervalSince1970: 1_001_800))
}

check(11, "timeLeftText") {
    expect(timeLeftText(.greatestFiniteMagnitude), "unlimited")
    expect(timeLeftText(29.7), "29s")
}

check(12, "encodeTabs") {
    expect(String(decoding: encodeTabs(["home", "search"]), as: UTF8.self), #"["home","search"]"#)
}

check(13, "decodeTabs") {
    expect(decodeTabs(Data(#"["a","b"]"#.utf8)), ["a", "b"])
    expect(decodeTabs(nil), [])
    expect(decodeTabs(Data("not json".utf8)), [])
}

check(14, "hourlyEntries") {
    let start = Date(timeIntervalSince1970: 0)
    let entries = hourlyEntries(start: start, cups: 2, count: 3)
    expect(entries.map(\.date), [start, start.addingTimeInterval(3600), start.addingTimeInterval(7200)])
    expect(entries.map(\.cups), [2, 2, 2])
}

check(15, "timeline") {
    let entries = [CupEntry(date: .now, cups: 1), CupEntry(date: .now, cups: 2)]
    expect(timeline(entries).entries.map(\.cups), [1, 2])
}

check(16, "previewSize") {
    expect(previewSize(.systemSmall), CGSize(width: 170, height: 170))
    expect(previewSize(.systemMedium), CGSize(width: 364, height: 170))
    expect(previewSize(.systemLarge), CGSize(width: 364, height: 382))
    expect(previewSize(.accessoryCircular), .zero)
}

check(17, "addCups") {
    expect(addCups(2, to: 3), 5)
    expect(addCups(5, to: 18), 20)
    expect(addCups(-4, to: 2), 0)
}

check(18, "titleText") {
    expect(titleText("Add Coffee"), "Add Coffee")
}

finish()
