// Quiz 6: Navigation (lessons 071-090)
//
// Replace each todo() with your own code, then run: ./quiz 6
// Check just one challenge, such as number 3: ./quiz 6 3
// Worked answers: quiz_answers.swift, next to this file

import Foundation
import Observation
import SwiftUI
import QuizSupport // todo(), check() and expect()

// 1. Return the path with the value pushed on top, as tapping a value link
// does. (Lesson 073)
func pushed(_ path: [Int], _ value: Int) -> [Int] {
    todo()
}

// 2. Return the path after "pop to root". (Lesson 074)
func poppedToRoot(_ path: [String]) -> [String] {
    todo()
}

// 3. Return the path after going back one screen. At the root, where the path
// is empty, nothing changes. (Lesson 074)
func backOne(_ path: [String]) -> [String] {
    todo()
}

// 4. Go back two screens, or to the root if there are fewer than two. Change
// the path in place. (Lesson 074)
func backTwo(_ path: inout [String]) {
    todo()
}

// 5. A deep link names a path of levels, such as "levels/1/2/3". Return the
// path [1, 2, 3]. Return [] if it doesn't start with "levels" or any part
// is not a number. "levels" alone is the root, []. (Lesson 074)
func path(fromLink link: String) -> [Int] {
    todo()
}

// 6. Return a NavigationPath holding the Int 3 and then the String "hi".
// (Lesson 073)
func mixedPath() -> NavigationPath {
    todo()
}

// 7. Start at the root and follow the taps: "push" pushes a screen, "back"
// goes back one (if there is one), "root" pops to the root. Return how many
// screens are on the path at the end. (Lesson 074)
func depth(after taps: [String]) -> Int {
    todo()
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
        todo()
    }

    func back() {
        todo()
    }

    func reset() {
        todo()
    }
}

// 9. Return the badge count for a tab: nil when there is nothing unread, so
// that no badge shows. (Lesson 076)
func badge(unread: Int) -> Int? {
    todo()
}

// 10. Name a sheet's detent: "medium", "large", or "other". (Lesson 079)
func name(of detent: PresentationDetent) -> String {
    todo()
}

// 11. Group names under their first letter, upper-cased, as a list with a
// section for each letter would. Skip empty names. (Lesson 085)
func sections(_ names: [String]) -> [String: [String]] {
    todo()
}

struct Mail: Equatable {
    let id: Int
    var isRead = false
}

// 12. A leading swipe toggled the read state of the mail with this id. Return
// the inbox with that mail changed. (Lesson 086)
func toggledRead(_ inbox: [Mail], id: Int) -> [Mail] {
    todo()
}

// 13. Return the list after .onDelete removed the rows at these offsets.
// (Lesson 087)
func deleting(_ items: [String], at offsets: IndexSet) -> [String] {
    todo()
}

// 14. Return the list after .onMove moved the rows at these offsets so they
// land before position `to`. (Lesson 087)
func moving(_ items: [String], from offsets: IndexSet, to: Int) -> [String] {
    todo()
}

// 15. Return the names that contain the search text, ignoring case. Empty
// text matches everything. (Lesson 089)
func search(_ names: [String], for text: String) -> [String] {
    todo()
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
    todo()
}

// 17. Return the suggestions to show under the search field: at most three
// names that start with the text, ignoring case, sorted. None when the text
// is empty. (Lesson 089)
func suggestions(_ names: [String], for text: String) -> [String] {
    todo()
}

// ---------------------------------------------------------------------------
// The checks for your answers. There is nothing to change below.
// ---------------------------------------------------------------------------

check(1, "pushed") {
    expect(pushed([], 1), [1])
    expect(pushed([1, 2], 3), [1, 2, 3])
}

check(2, "poppedToRoot") {
    expect(poppedToRoot(["a", "b", "c"]), [])
    expect(poppedToRoot([]), [])
}

check(3, "backOne") {
    expect(backOne(["a", "b"]), ["a"])
    expect(backOne([]), [])
}

check(4, "backTwo") {
    var path = ["a", "b", "c"]
    backTwo(&path)
    expect(path, ["a"])
    path = ["a"]
    backTwo(&path)
    expect(path, [])
    backTwo(&path)
    expect(path, [])
}

check(5, "pathFromLink") {
    expect(path(fromLink: "levels/1/2/3"), [1, 2, 3])
    expect(path(fromLink: "levels"), [])
    expect(path(fromLink: "levels/4/x"), [])
    expect(path(fromLink: "photos/1"), [])
}

check(6, "mixedPath") {
    let path = mixedPath()
    expect(path.count, 2)
    var expected = NavigationPath()
    expected.append(3)
    expected.append("hi")
    expect(path == expected, "expected the path [3, \"hi\"]")
}

check(7, "depth") {
    expect(depth(after: ["push", "push", "back", "push"]), 2)
    expect(depth(after: ["back", "back", "push"]), 1)
    expect(depth(after: ["push", "push", "root", "push"]), 1)
    expect(depth(after: []), 0)
}

check(8, "Router") {
    let router = Router()
    router.show(.profile("ada"))
    router.show(.settings)
    expect(router.path, [.profile("ada"), .settings])
    router.back()
    expect(router.path, [.profile("ada")])
    router.back()
    router.back()
    expect(router.path, [])
    router.show(.settings)
    router.show(.settings)
    router.reset()
    expect(router.path, [])
}

check(9, "badge") {
    expect(badge(unread: 4), 4)
    expect(badge(unread: 0), nil)
}

check(10, "detentName") {
    expect(name(of: .medium), "medium")
    expect(name(of: .large), "large")
    expect(name(of: .height(100)), "other")
}

check(11, "sections") {
    expect(sections(["apple", "Avocado", "banana", ""]), ["A": ["apple", "Avocado"], "B": ["banana"]])
    expect(sections([]), [:])
}

check(12, "toggledRead") {
    let inbox = [Mail(id: 1), Mail(id: 2, isRead: true)]
    expect(toggledRead(inbox, id: 1), [Mail(id: 1, isRead: true), Mail(id: 2, isRead: true)])
    expect(toggledRead(inbox, id: 2), [Mail(id: 1), Mail(id: 2, isRead: false)])
    expect(toggledRead(inbox, id: 9), inbox)
}

check(13, "deleting") {
    expect(deleting(["a", "b", "c", "d"], at: [1]), ["a", "c", "d"])
    expect(deleting(["a", "b", "c", "d"], at: [0, 3]), ["b", "c"])
}

check(14, "moving") {
    expect(moving(["a", "b", "c", "d"], from: [0], to: 3), ["b", "c", "a", "d"])
    expect(moving(["a", "b", "c", "d"], from: [3], to: 0), ["d", "a", "b", "c"])
    expect(moving(["a", "b", "c", "d"], from: [0, 1], to: 4), ["c", "d", "a", "b"])
}

check(15, "search") {
    let names = ["Apple", "Pineapple", "Pear"]
    expect(search(names, for: "apple"), ["Apple", "Pineapple"])
    expect(search(names, for: "PEA"), ["Pear"])
    expect(search(names, for: ""), names)
    expect(search(names, for: "kiwi"), [])
}

check(16, "scopedSearch") {
    let foods = [Food(name: "Apple", isFruit: true), Food(name: "Asparagus", isFruit: false),
                 Food(name: "Banana", isFruit: true)]
    expect(search(foods, for: "a", in: .all), ["Apple", "Asparagus", "Banana"])
    expect(search(foods, for: "as", in: .vegetable), ["Asparagus"])
    expect(search(foods, for: "", in: .fruit), ["Apple", "Banana"])
    expect(search(foods, for: "as", in: .fruit), [])
}

check(17, "suggestions") {
    let names = ["Banana", "Apricot", "apple", "Avocado", "Asparagus"]
    expect(suggestions(names, for: "a"), ["Apricot", "Asparagus", "Avocado"])
    expect(suggestions(names, for: "AP"), ["Apricot", "apple"])
    expect(suggestions(names, for: ""), [])
}

finish()
