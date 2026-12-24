// Worked answers for quiz 4: State and data flow
//
// There is often more than one good answer. If the checks pass, yours is fine.

// A box that holds a Bool, for challenge 1. A Binding's closures are
// @Sendable, so what they capture must be Sendable; `@unchecked` is our
// promise that this box is used from one thread only.
final class Box: @unchecked Sendable {
    var value = false
}

// 1. Make a Binding that reads and writes the box's value, with
// Binding(get:set:). (Lesson 042)
func binding(to box: Box) -> Binding<Bool> {
    Binding(get: { box.value }, set: { box.value = $0 })
}

// 2. Make a Binding that is always the opposite of the one given: reading
// gives !value, and writing x stores !x. (Lesson 042)
func negated(_ flag: Binding<Bool>) -> Binding<Bool> {
    Binding(get: { !flag.wrappedValue }, set: { flag.wrappedValue = !$0 })
}

// 3. Make a String binding for a number, as a text field would need. Reading
// gives the number as text. Writing text that is a number stores it; any other
// text leaves the number as it was. (Lesson 042)
func textBinding(_ number: Binding<Int>) -> Binding<String> {
    Binding(
        get: { String(number.wrappedValue) },
        set: { text in
            if let value = Int(text) { number.wrappedValue = value }
        }
    )
}

@Observable
final class Scoreboard {
    var home = 0
    var away = 0
    var lastEvent = "Kick-off"

    // 4. Add a goal for the home or away side, and set lastEvent to "Goal for
    // home" or "Goal for away". (Lesson 043)
    func goal(forHome: Bool) {
        if forHome { home += 1 } else { away += 1 }
        lastEvent = forHome ? "Goal for home" : "Goal for away"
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
    withObservationTracking {
        _ = board.home // only this read is tracked
    } onChange: {
        counter.count += 1
    }
}

@Observable
final class Profile {
    var name = "Ada"
    var age = 36
}

// 6. Return a binding to the profile's age. Bindable(profile) is what the
// @Bindable wrapper makes. (Lesson 044)
func ageBinding(_ profile: Profile) -> Binding<Int> {
    Bindable(profile).age
}

// 7. Return environment values with the locale set to "fr_FR" and the color
// scheme set to dark. Start from EnvironmentValues(). (Lesson 045)
func frenchDark() -> EnvironmentValues {
    var values = EnvironmentValues()
    values.locale = Locale(identifier: "fr_FR")
    values.colorScheme = .dark
    return values
}

extension EnvironmentValues {
    @Entry var cardTint = "blue"
}

// 8. Return environment values with the custom `cardTint` set to the tint
// given. (Lesson 046)
func withTint(_ tint: String) -> EnvironmentValues {
    var values = EnvironmentValues()
    values.cardTint = tint
    return values
}

@Observable
final class Cart {
    var items: [String] = []
}

// 9. A view reads `@Environment(Cart.self) var cart: Cart?`. Return "N items"
// (or "1 item") for a cart, or "No cart" for nil. (Lesson 047)
func cartSummary(_ cart: Cart?) -> String {
    guard let cart else { return "No cart" }
    let count = cart.items.count
    return "\(count) \(count == 1 ? "item" : "items")"
}

// 10. onChange runs only when a value really changes. Given the values a
// property held over time, return a line "old -> new" for each change.
// [1, 1, 2] gives ["1 -> 2"]. (Lesson 048)
func changeLog(_ values: [Int]) -> [String] {
    zip(values, values.dropFirst())
        .filter { $0 != $1 }
        .map { "\($0) -> \($1)" }
}

// 11. `.task(id: city)` cancels the running load when the city changes.
// Each tap starts a load that takes `duration` seconds. Return the cities
// whose load finished: those not followed by another tap within `duration`.
// (Lesson 049)
func finishedLoads(taps: [(city: String, at: Double)], duration: Double) -> [String] {
    var finished: [String] = []
    for (index, tap) in taps.enumerated() {
        // The next tap, if any, cancels this load unless it came too late.
        let nextTap = index + 1 < taps.count ? taps[index + 1].at : Double.infinity
        if nextTap - tap.at >= duration {
            finished.append(tap.city)
        }
    }
    return finished
}

// 12. ForEach keeps a row's state while its id stays. Return the ids whose
// rows keep their state when the list changes from `old` to `new`.
// (Lesson 050)
func keptIDs(old: [String], new: [String]) -> Set<String> {
    Set(old).intersection(new)
}

struct MaxWidthKey: PreferenceKey {
    static let defaultValue: CGFloat = 0

    // 13. Keep the larger of the value so far and the next one. (Lesson 051)
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = max(value, nextValue())
    }
}

struct TitlesKey: PreferenceKey {
    static let defaultValue: [String] = []

    // 14. Collect every child's titles, in order. (Lesson 051)
    static func reduce(value: inout [String], nextValue: () -> [String]) {
        value += nextValue()
    }
}

enum Field: Hashable {
    case name, email, city
}

// 15. Return the field after this one: name, email, city, then back to name.
// With no focus (nil), start at name. (Lesson 052)
func next(after field: Field?) -> Field? {
    switch field {
    case .name: .email
    case .email: .city
    case .city, nil: .name
    }
}

// 16. Return the first empty field, to focus it, or nil when all are filled.
// (Lesson 052)
func firstEmpty(name: String, email: String, city: String) -> Field? {
    if name.isEmpty { return .name }
    if email.isEmpty { return .email }
    if city.isEmpty { return .city }
    return nil
}

// 17. Add 1 to the Int stored under "launches" (0 if none) and return the new
// count. This is what @AppStorage does with UserDefaults. (Lesson 053)
func countLaunch(in defaults: UserDefaults) -> Int {
    let count = defaults.integer(forKey: "launches") + 1 // integer(forKey:) is 0 when missing
    defaults.set(count, forKey: "launches")
    return count
}

enum Units: String {
    case metric, imperial
}

// 18. Read the units stored as a raw String under "units". Return .metric if
// there is none or it is not a valid raw value. (Lesson 053)
func loadUnits(from defaults: UserDefaults) -> Units {
    defaults.string(forKey: "units").flatMap(Units.init(rawValue:)) ?? .metric
}

// 19. Name the phase: "active", "inactive" or "background" (and "unknown"
// for any future case). (Lesson 054)
func phaseName(_ phase: ScenePhase) -> String {
    switch phase {
    case .active: "active"
    case .inactive: "inactive"
    case .background: "background"
    @unknown default: "unknown"
    }
}

// 20. Save when the app moves into the background from another phase.
// (Lesson 054)
func shouldSave(from old: ScenePhase, to new: ScenePhase) -> Bool {
    new == .background && old != .background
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
        books.filter { !unreadOnly || !$0.isRead }.map(\.title)
    }
}

@Observable
final class TodoStore {
    var items: [String] = []

    // 22. Add the title with spaces trimmed from both ends, but only if it is
    // not empty and not already in the list. Return whether it was added.
    // (Lesson 056)
    func add(_ title: String) -> Bool {
        let trimmed = title.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty, !items.contains(trimmed) else { return false }
        items.append(trimmed)
        return true
    }
}
