// Quiz 4: State and data flow (lessons 041-056)
//
// Replace each todo() with your own code, then run: ./quiz 4
// Check just one challenge, such as number 3: ./quiz 4 3
// Worked answers: quiz_answers.swift, next to this file

import QuizSupport // todo(), check() and expect()
import SwiftUI
import Observation

// A box that holds a Bool, for challenge 1. A Binding's closures are
// @Sendable, so what they capture must be Sendable; `@unchecked` is our
// promise that this box is used from one thread only.
final class Box: @unchecked Sendable {
    var value = false
}

// 1. Make a Binding that reads and writes the box's value, with
// Binding(get:set:). (Lesson 042)
func binding(to box: Box) -> Binding<Bool> {
    todo()
}

// 2. Make a Binding that is always the opposite of the one given: reading
// gives !value, and writing x stores !x. (Lesson 042)
func negated(_ flag: Binding<Bool>) -> Binding<Bool> {
    todo()
}

// 3. Make a String binding for a number, as a text field would need. Reading
// gives the number as text. Writing text that is a number stores it; any other
// text leaves the number as it was. (Lesson 042)
func textBinding(_ number: Binding<Int>) -> Binding<String> {
    todo()
}

@Observable
final class Scoreboard {
    var home = 0
    var away = 0
    var lastEvent = "Kick-off"

    // 4. Add a goal for the home or away side, and set lastEvent to "Goal for
    // home" or "Goal for away". (Lesson 043)
    func goal(forHome: Bool) {
        todo()
    }
}

// Counts calls from any thread, for challenge 5.
final class CallCounter: @unchecked Sendable {
    var count = 0
}

// 5. SwiftUI watches only the properties a body reads. Do the same: use
// withObservationTracking to read only `board.home`, and add 1 to
// `counter.count` when it changes. (Lesson 043)
func watchHome(of board: Scoreboard, counter: CallCounter) {
    todo()
}

@Observable
final class Profile {
    var name = "Ada"
    var age = 36
}

// 6. Return a binding to the profile's age. Bindable(profile) is what the
// @Bindable wrapper makes. (Lesson 044)
func ageBinding(_ profile: Profile) -> Binding<Int> {
    todo()
}

// 7. Return environment values with the locale set to "fr_FR" and the color
// scheme set to dark. Start from EnvironmentValues(). (Lesson 045)
func frenchDark() -> EnvironmentValues {
    todo()
}

extension EnvironmentValues {
    @Entry var cardTint = "blue"
}

// 8. Return environment values with the custom `cardTint` set to the tint
// given. (Lesson 046)
func withTint(_ tint: String) -> EnvironmentValues {
    todo()
}

@Observable
final class Cart {
    var items: [String] = []
}

// 9. A view reads `@Environment(Cart.self) var cart: Cart?`. Return "N items"
// (or "1 item") for a cart, or "No cart" for nil. (Lesson 047)
func cartSummary(_ cart: Cart?) -> String {
    todo()
}

// 10. onChange runs only when a value really changes. Given the values a
// property held over time, return a line "old -> new" for each change.
// [1, 1, 2] gives ["1 -> 2"]. (Lesson 048)
func changeLog(_ values: [Int]) -> [String] {
    todo()
}

// 11. `.task(id: city)` cancels the running load when the city changes.
// Each tap starts a load that takes `duration` seconds. Return the cities
// whose load finished: those not followed by another tap within `duration`.
// (Lesson 049)
func finishedLoads(taps: [(city: String, at: Double)], duration: Double) -> [String] {
    todo()
}

// 12. ForEach keeps a row's state while its id stays. Return the ids whose
// rows keep their state when the list changes from `old` to `new`.
// (Lesson 050)
func keptIDs(old: [String], new: [String]) -> Set<String> {
    todo()
}

struct MaxWidthKey: PreferenceKey {
    static let defaultValue: CGFloat = 0

    // 13. Keep the larger of the value so far and the next one. (Lesson 051)
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        todo()
    }
}

struct TitlesKey: PreferenceKey {
    static let defaultValue: [String] = []

    // 14. Collect every child's titles, in order. (Lesson 051)
    static func reduce(value: inout [String], nextValue: () -> [String]) {
        todo()
    }
}

enum Field: Hashable {
    case name, email, city
}

// 15. Return the field after this one: name, email, city, then back to name.
// With no focus (nil), start at name. (Lesson 052)
func next(after field: Field?) -> Field? {
    todo()
}

// 16. Return the first empty field, to focus it, or nil when all are filled.
// (Lesson 052)
func firstEmpty(name: String, email: String, city: String) -> Field? {
    todo()
}

// 17. Add 1 to the Int stored under "launches" (0 if none) and return the new
// count. This is what @AppStorage does with UserDefaults. (Lesson 053)
func countLaunch(in defaults: UserDefaults) -> Int {
    todo()
}

enum Units: String {
    case metric, imperial
}

// 18. Read the units stored as a raw String under "units". Return .metric if
// there is none or it is not a valid raw value. (Lesson 053)
func loadUnits(from defaults: UserDefaults) -> Units {
    todo()
}

// 19. Name the phase: "active", "inactive" or "background" (and "unknown"
// for any future case). (Lesson 054)
func phaseName(_ phase: ScenePhase) -> String {
    todo()
}

// 20. Save when the app moves into the background from another phase.
// (Lesson 054)
func shouldSave(from old: ScenePhase, to new: ScenePhase) -> Bool {
    todo()
}

@Observable
final class Book: Identifiable {
    let id = UUID()
    var title: String
    var isRead = false
    init(title: String) { self.title = title }
}

@Observable
final class Library {
    var books: [Book] = []

    // 21. Return the titles of the books not yet read, in order, if
    // `unreadOnly` is true; otherwise every title. (Lesson 055)
    func titles(unreadOnly: Bool) -> [String] {
        todo()
    }
}

@Observable
final class TodoStore {
    var items: [String] = []

    // 22. Add the title with spaces trimmed from both ends, but only if it is
    // not empty and not already in the list. Return whether it was added.
    // (Lesson 056)
    func add(_ title: String) -> Bool {
        todo()
    }
}

// ---------------------------------------------------------------------------
// The checks for your answers. There is nothing to change below.
// ---------------------------------------------------------------------------

check(1, "binding") {
    let box = Box()
    let flag = binding(to: box)
    flag.wrappedValue = true
    expect(box.value, true)
    box.value = false
    expect(flag.wrappedValue, false)
}

check(2, "negated") {
    var stored = true
    let flag = Binding(get: { stored }, set: { stored = $0 })
    let opposite = negated(flag)
    expect(opposite.wrappedValue, false)
    opposite.wrappedValue = true
    expect(stored, false)
}

check(3, "textBinding") {
    var number = 7
    let text = textBinding(Binding(get: { number }, set: { number = $0 }))
    expect(text.wrappedValue, "7")
    text.wrappedValue = "42"
    expect(number, 42)
    text.wrappedValue = "forty"
    expect(number, 42)
}

check(4, "goal") {
    let board = Scoreboard()
    board.goal(forHome: true)
    board.goal(forHome: false)
    board.goal(forHome: true)
    expect(board.home, 2)
    expect(board.away, 1)
    expect(board.lastEvent, "Goal for home")
}

check(5, "watchHome") {
    let board = Scoreboard()
    let counter = CallCounter()
    watchHome(of: board, counter: counter)
    board.away += 1
    expect(counter.count, 0)
    board.home += 1
    expect(counter.count, 1)
}

check(6, "ageBinding") {
    let profile = Profile()
    let age = ageBinding(profile)
    expect(age.wrappedValue, 36)
    age.wrappedValue = 37
    expect(profile.age, 37)
}

check(7, "frenchDark") {
    let values = frenchDark()
    expect(values.locale.identifier, "fr_FR")
    expect(values.colorScheme == .dark, true)
}

check(8, "withTint") {
    expect(EnvironmentValues().cardTint, "blue")
    expect(withTint("orange").cardTint, "orange")
}

check(9, "cartSummary") {
    let cart = Cart()
    cart.items = ["Apples", "Bread"]
    expect(cartSummary(cart), "2 items")
    cart.items = ["Cheese"]
    expect(cartSummary(cart), "1 item")
    expect(cartSummary(nil), "No cart")
}

check(10, "changeLog") {
    expect(changeLog([1, 1, 2, 2, 3]), ["1 -> 2", "2 -> 3"])
    expect(changeLog([5, 5]), [])
    expect(changeLog([]), [])
}

check(11, "finishedLoads") {
    let taps: [(city: String, at: Double)] = [("Oslo", 0), ("Cairo", 3), ("Lima", 3.5), ("Oslo", 4)]
    expect(finishedLoads(taps: taps, duration: 1.5), ["Oslo", "Oslo"])
    expect(finishedLoads(taps: [("Lima", 0)], duration: 1.5), ["Lima"])
}

check(12, "keptIDs") {
    expect(keptIDs(old: ["a", "b", "c"], new: ["c", "a", "d"]), ["a", "c"])
    expect(keptIDs(old: [], new: ["x"]), [])
}

check(13, "MaxWidthKey") {
    var value = MaxWidthKey.defaultValue
    for width: CGFloat in [40, 106, 55] {
        MaxWidthKey.reduce(value: &value) { width }
    }
    expect(value, 106)
}

check(14, "TitlesKey") {
    var value = TitlesKey.defaultValue
    for titles in [["Home"], [], ["Profile", "Settings"]] {
        TitlesKey.reduce(value: &value) { titles }
    }
    expect(value, ["Home", "Profile", "Settings"])
}

check(15, "next") {
    expect(next(after: nil), .name)
    expect(next(after: .name), .email)
    expect(next(after: .email), .city)
    expect(next(after: .city), .name)
}

check(16, "firstEmpty") {
    expect(firstEmpty(name: "Ada", email: "", city: ""), .email)
    expect(firstEmpty(name: "", email: "a@b.c", city: "Rome"), .name)
    expect(firstEmpty(name: "Ada", email: "a@b.c", city: "Rome"), nil)
}

check(17, "countLaunch") {
    let defaults = UserDefaults(suiteName: "quiz04.launches")!
    defaults.removePersistentDomain(forName: "quiz04.launches")
    expect(countLaunch(in: defaults), 1)
    expect(countLaunch(in: defaults), 2)
    expect(defaults.integer(forKey: "launches"), 2)
    defaults.removePersistentDomain(forName: "quiz04.launches")
}

check(18, "loadUnits") {
    let defaults = UserDefaults(suiteName: "quiz04.units")!
    defaults.removePersistentDomain(forName: "quiz04.units")
    expect(loadUnits(from: defaults), .metric)
    defaults.set("imperial", forKey: "units")
    expect(loadUnits(from: defaults), .imperial)
    defaults.set("furlongs", forKey: "units")
    expect(loadUnits(from: defaults), .metric)
    defaults.removePersistentDomain(forName: "quiz04.units")
}

check(19, "phaseName") {
    expect(phaseName(.active), "active")
    expect(phaseName(.inactive), "inactive")
    expect(phaseName(.background), "background")
}

check(20, "shouldSave") {
    expect(shouldSave(from: .inactive, to: .background), true)
    expect(shouldSave(from: .active, to: .inactive), false)
    expect(shouldSave(from: .background, to: .background), false)
}

check(21, "titles") {
    let library = Library()
    library.books = [Book(title: "Dune"), Book(title: "Emma"), Book(title: "Ulysses")]
    library.books[1].isRead = true
    expect(library.titles(unreadOnly: true), ["Dune", "Ulysses"])
    expect(library.titles(unreadOnly: false), ["Dune", "Emma", "Ulysses"])
}

check(22, "add") {
    let store = TodoStore()
    expect(store.add("  Buy milk "), true)
    expect(store.add("   "), false)
    expect(store.add("Buy milk"), false)
    expect(store.add("Call Sam"), true)
    expect(store.items, ["Buy milk", "Call Sam"])
}

finish()
