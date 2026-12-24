// Worked answers for quiz 5: Controls and forms
//
// There is often more than one good answer. If the checks pass, yours is fine.

// 1. A custom ButtonStyle shrinks the label while it is pressed. Return 0.9
// when pressed and 1 otherwise. (Lesson 057)
func pressedScale(isPressed: Bool) -> Double {
    isPressed ? 0.9 : 1
}

// 2. A Toggle with many sources shows "on" when all are on, "off" when all
// are off, and "mixed" otherwise. An empty list counts as "off".
// (Lesson 058)
func toggleState(_ values: [Bool]) -> String {
    if !values.isEmpty && values.allSatisfy({ $0 }) { return "on" }
    if values.allSatisfy({ !$0 }) { return "off" }
    return "mixed"
}

enum Flavor: String, CaseIterable {
    case vanilla, chocolate, strawberry
}

// 3. Return the picker's row titles: each case's raw value, capitalized, in
// order. (Lesson 059)
func flavorTitles() -> [String] {
    Flavor.allCases.map { $0.rawValue.capitalized }
}

// 4. A Picker shows the row whose tag equals the selection. Return that row's
// title, or nil when no tag matches. (Lesson 059)
func selectedTitle(titles: [String], tags: [Int], selection: Int) -> String? {
    guard let index = tags.firstIndex(of: selection) else { return nil }
    return titles[index]
}

// 5. A Slider with `step:` snaps to the nearest step from the start of its
// range, and stays inside the range. Return the snapped value. (Lesson 061)
func snap(_ value: Double, in range: ClosedRange<Double>, step: Double) -> Double {
    let clamped = min(max(value, range.lowerBound), range.upperBound)
    let steps = ((clamped - range.lowerBound) / step).rounded()
    return min(range.lowerBound + steps * step, range.upperBound)
}

// 6. A Stepper with a range stops at the ends. Return the value after one
// press that adds `step` (which may be negative). (Lesson 061)
func stepped(_ value: Int, by step: Int, in range: ClosedRange<Int>) -> Int {
    min(max(value + step, range.lowerBound), range.upperBound)
}

// 7. A TextField with `value:` keeps the old number when the text is not a
// whole number. Leading and trailing spaces are fine. (Lesson 062)
func parsedNumber(_ text: String, old: Int) -> Int {
    Int(text.trimmingCharacters(in: .whitespaces)) ?? old
}

// 8. Format the amount as euros for the "en_US" locale, as `format:
// .currency(code: "EUR")` would: 4.5 gives "€4.50". (Lesson 062)
func euros(_ amount: Double) -> String {
    amount.formatted(.currency(code: "EUR").locale(Locale(identifier: "en_US")))
}

enum Field: Hashable {
    case email, phone, amount, code
}

// 9. Pressing Return moves focus to the next field in the order above. After
// the last one, focus goes away (nil). (Lesson 063)
func afterSubmit(_ field: Field) -> Field? {
    switch field {
    case .email: .phone
    case .phone: .amount
    case .amount: .code
    case .code: nil
    }
}

// 10. Tidy an email address: trim spaces and newlines from both ends and
// make it lowercase. (Lesson 063)
func tidyEmail(_ text: String) -> String {
    text.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
}

// 11. Show the password, or one "•" for each character when it is hidden.
// (Lesson 064)
func displayed(_ password: String, shown: Bool) -> String {
    shown ? password : String(repeating: "•", count: password.count)
}

// 12. Return the counter under a TextEditor, such as "12 / 200", and whether
// the text is over the limit. (Lesson 064)
func counter(_ text: String, limit: Int) -> (String, Bool) {
    ("\(text.count) / \(limit)", text.count > limit)
}

// 13. Return the range from the start of the given day to 90 days after
// that start, using the calendar given. (Lesson 065)
func nextNinetyDays(from date: Date, calendar: Calendar) -> ClosedRange<Date> {
    let start = calendar.startOfDay(for: date)
    return start...calendar.date(byAdding: .day, value: 90, to: start)!
}

// 14. Move a date into the range: dates before it become its start, dates
// after it become its end. (Lesson 065)
func clamp(_ date: Date, to range: ClosedRange<Date>) -> Date {
    min(max(date, range.lowerBound), range.upperBound)
}

// 15. Return the color as "#RRGGBB" in upper case. Each component is 0...1;
// multiply by 255 and round. (Lesson 066)
func hex(red: Double, green: Double, blue: Double) -> String {
    "#" + [red, green, blue]
        .map { String(format: "%02X", Int(($0 * 255).rounded())) }
        .joined()
}

// 16. Resolve the color in the environment given (Color.resolve(in:)), and
// return its hex string, as in challenge 15. (Lesson 066)
func hex(of color: Color, in environment: EnvironmentValues) -> String {
    let resolved = color.resolve(in: environment)
    return hex(red: Double(resolved.red), green: Double(resolved.green), blue: Double(resolved.blue))
}

// 17. Format a size in bytes the way the Storage row does, with
// `.byteCount(style: .file)` and the "en_US" locale: 1_250_000_000 gives
// "1.25 GB". (Lesson 067)
func storageText(_ bytes: Int64) -> String {
    bytes.formatted(.byteCount(style: .file).locale(Locale(identifier: "en_US")))
}

struct FileItem: Equatable {
    var name: String
    var size: Int
}

// 18. The Sort by picker in a Menu offers "Name" (A to Z) and "Size" (largest
// first). Return the files sorted by the order given. (Lesson 068)
func sorted(_ files: [FileItem], by order: String) -> [FileItem] {
    order == "Size"
        ? files.sorted { $0.size > $1.size }
        : files.sorted { $0.name < $1.name }
}

// 19. Return how far along the work is, from 0 to 1, as a ProgressView would
// show it. Clamp to 0...1, and return 0 when the total is 0. (Lesson 069)
func fraction(done: Double, total: Double) -> Double {
    guard total > 0 else { return 0 }
    return min(max(done / total, 0), 1)
}

// 20. Where does the value sit in the gauge's range, from 0 to 1? 25 in
// 0...50 is 0.5. Clamp to 0...1. (Lesson 069)
func gaugePosition(_ value: Double, in range: ClosedRange<Double>) -> Double {
    let position = (value - range.lowerBound) / (range.upperBound - range.lowerBound)
    return min(max(position, 0), 1)
}

struct SignUp {
    var username = ""
    var password = ""
    var acceptsTerms = false

    // 21. Return "At least 3 characters" when the username (trimmed of
    // spaces) is shorter than 3, "Letters and digits only" when it holds
    // anything else, or nil when it is fine. (Lesson 070)
    var usernameError: String? {
        let name = username.trimmingCharacters(in: .whitespaces)
        if name.count < 3 { return "At least 3 characters" }
        if !name.allSatisfy({ $0.isLetter || $0.isNumber }) { return "Letters and digits only" }
        return nil
    }

    // 22. Valid when the username has no error, the password has at least 8
    // characters including a digit, and the terms are accepted. (Lesson 070)
    var isValid: Bool {
        usernameError == nil
            && password.count >= 8
            && password.contains(where: \.isNumber)
            && acceptsTerms
    }
}
