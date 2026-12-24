// Worked answers for quiz 6: Navigation
//
// There is often more than one good answer. If the checks pass, yours is fine.

import Foundation
import Observation
import SwiftUI

// 1. Return the path with the value pushed on top, as tapping a value link
// does. (Lesson 073)
func pushed(_ path: [Int], _ value: Int) -> [Int] {
    path + [value]
}

// 2. Return the path after "pop to root". (Lesson 074)
func poppedToRoot(_ path: [String]) -> [String] {
    []
}

// 3. Return the path after going back one screen. At the root, where the path
// is empty, nothing changes. (Lesson 074)
func backOne(_ path: [String]) -> [String] {
    Array(path.dropLast())
}

// 4. Go back two screens, or to the root if there are fewer than two. Change
// the path in place. (Lesson 074)
func backTwo(_ path: inout [String]) {
    path.removeLast(min(2, path.count))
}

// 5. A deep link names a path of levels, such as "levels/1/2/3". Return the
// path [1, 2, 3]. Return [] if it doesn't start with "levels" or any part
// is not a number. "levels" alone is the root, []. (Lesson 074)
func path(fromLink link: String) -> [Int] {
    let parts = link.split(separator: "/").map(String.init)
    guard parts.first == "levels" else { return [] }
    let numbers = parts.dropFirst().compactMap { Int($0) }
    return numbers.count == parts.count - 1 ? numbers : []
}

// 6. Return a NavigationPath holding the Int 3 and then the String "hi".
// (Lesson 073)
func mixedPath() -> NavigationPath {
    var path = NavigationPath()
    path.append(3)
    path.append("hi")
    return path
}

// 7. Start at the root and follow the taps: "push" pushes a screen, "back"
// goes back one (if there is one), "root" pops to the root. Return how many
// screens are on the path at the end. (Lesson 074)
func depth(after taps: [String]) -> Int {
    var depth = 0
    for tap in taps {
        switch tap {
        case "push": depth += 1
        case "back": depth = max(0, depth - 1)
        case "root": depth = 0
        default: break
        }
    }
    return depth
}

// A route in an app with a router: a screen to show.
enum Route: Hashable {
    case profile(String)
    case settings
}

// 8. Fill in the router's methods. show pushes, back removes the top screen
// (if any), and reset pops to the root. (Lesson 074)
@MainActor @Observable
final class Router {
    var path: [Route] = []

    func show(_ route: Route) {
        path.append(route)
    }

    func back() {
        if !path.isEmpty { path.removeLast() }
    }

    func reset() {
        path.removeAll()
    }
}

// 9. Return the badge count for a tab: nil when there is nothing unread, so
// that no badge shows. (Lesson 076)
func badge(unread: Int) -> Int? {
    unread > 0 ? unread : nil
}

// 10. Name a sheet's detent: "medium", "large", or "other". (Lesson 079)
func name(of detent: PresentationDetent) -> String {
    switch detent {
    case .medium: "medium"
    case .large: "large"
    default: "other"
    }
}

// 11. Group names under their first letter, upper-cased, as a list with a
// section for each letter would. Skip empty names. (Lesson 085)
func sections(_ names: [String]) -> [String: [String]] {
    Dictionary(grouping: names.filter { !$0.isEmpty }) { String($0.prefix(1)).uppercased() }
}

struct Mail: Equatable {
    let id: Int
    var isRead = false
}

// 12. A leading swipe toggled the read state of the mail with this id. Return
// the inbox with that mail changed. (Lesson 086)
func toggledRead(_ inbox: [Mail], id: Int) -> [Mail] {
    inbox.map { mail in
        var mail = mail
        if mail.id == id { mail.isRead.toggle() }
        return mail
    }
}

// 13. Return the list after .onDelete removed the rows at these offsets.
// (Lesson 087)
func deleting(_ items: [String], at offsets: IndexSet) -> [String] {
    var items = items
    items.remove(atOffsets: offsets)
    return items
}

// 14. Return the list after .onMove moved the rows at these offsets so they
// land before position `to`. (Lesson 087)
func moving(_ items: [String], from offsets: IndexSet, to: Int) -> [String] {
    var items = items
    items.move(fromOffsets: offsets, toOffset: to)
    return items
}

// 15. Return the names that contain the search text, ignoring case. Empty
// text matches everything. (Lesson 089)
func search(_ names: [String], for text: String) -> [String] {
    text.isEmpty ? names : names.filter { $0.localizedStandardContains(text) }
}

enum Scope {
    case all, fruit, vegetable
}

struct Food {
    let name: String
    let isFruit: Bool
}

// 16. Search with a scope: .all, only fruit, or only vegetables. Return the
// names of the matching foods. (Lesson 089)
func search(_ foods: [Food], for text: String, in scope: Scope) -> [String] {
    foods.filter { food in
        switch scope {
        case .all: true
        case .fruit: food.isFruit
        case .vegetable: !food.isFruit
        }
    }
    .map(\.name)
    .filter { text.isEmpty || $0.localizedStandardContains(text) }
}

// 17. Return the suggestions to show under the search field: at most three
// names that start with the text, ignoring case, sorted. None when the text
// is empty. (Lesson 089)
func suggestions(_ names: [String], for text: String) -> [String] {
    guard !text.isEmpty else { return [] }
    return Array(names.filter { $0.lowercased().hasPrefix(text.lowercased()) }.sorted().prefix(3))
}
