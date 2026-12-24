// Quiz 5: Controls and forms (lessons 057-070)
//
// Replace each todo() with your own code, then run: ./quiz 5
// Check just one challenge, such as number 3: ./quiz 5 3
// Worked answers: quiz_answers.swift, next to this file

import QuizSupport // todo(), check() and expect()
import SwiftUI

// 1. A custom ButtonStyle shrinks the label while it is pressed. Return 0.9
// when pressed and 1 otherwise. (Lesson 057)
func pressedScale(isPressed: Bool) -> Double {
    todo()
}

// 2. A Toggle with many sources shows "on" when all are on, "off" when all
// are off, and "mixed" otherwise. An empty list counts as "off".
// (Lesson 058)
func toggleState(_ values: [Bool]) -> String {
    todo()
}

enum Flavor: String, CaseIterable {
    case vanilla, chocolate, strawberry
}

// 3. Return the picker's row titles: each case's raw value, capitalized, in
// order. (Lesson 059)
func flavorTitles() -> [String] {
    todo()
}

// 4. A Picker shows the row whose tag equals the selection. Return that row's
// title, or nil when no tag matches. (Lesson 059)
func selectedTitle(titles: [String], tags: [Int], selection: Int) -> String? {
    todo()
}

// 5. A Slider with `step:` snaps to the nearest step from the start of its
// range, and stays inside the range. Return the snapped value. (Lesson 061)
func snap(_ value: Double, in range: ClosedRange<Double>, step: Double) -> Double {
    todo()
}

// 6. A Stepper with a range stops at the ends. Return the value after one
// press that adds `step` (which may be negative). (Lesson 061)
func stepped(_ value: Int, by step: Int, in range: ClosedRange<Int>) -> Int {
    todo()
}

// 7. A TextField with `value:` keeps the old number when the text is not a
// whole number. Leading and trailing spaces are fine. (Lesson 062)
func parsedNumber(_ text: String, old: Int) -> Int {
    todo()
}

// 8. Format the amount as euros for the "en_US" locale, as `format:
// .currency(code: "EUR")` would: 4.5 gives "€4.50". (Lesson 062)
func euros(_ amount: Double) -> String {
    todo()
}

enum Field: Hashable {
    case email, phone, amount, code
}

// 9. Pressing Return moves focus to the next field in the order above. After
// the last one, focus goes away (nil). (Lesson 063)
func afterSubmit(_ field: Field) -> Field? {
    todo()
}

// 10. Tidy an email address: trim spaces and newlines from both ends and
// make it lowercase. (Lesson 063)
func tidyEmail(_ text: String) -> String {
    todo()
}

// 11. Show the password, or one "•" for each character when it is hidden.
// (Lesson 064)
func displayed(_ password: String, shown: Bool) -> String {
    todo()
}

// 12. Return the counter under a TextEditor, such as "12 / 200", and whether
// the text is over the limit. (Lesson 064)
func counter(_ text: String, limit: Int) -> (String, Bool) {
    todo()
}

// 13. Return the range from the start of the given day to 90 days after
// that start, using the calendar given. (Lesson 065)
func nextNinetyDays(from date: Date, calendar: Calendar) -> ClosedRange<Date> {
    todo()
}

// 14. Move a date into the range: dates before it become its start, dates
// after it become its end. (Lesson 065)
func clamp(_ date: Date, to range: ClosedRange<Date>) -> Date {
    todo()
}

// 15. Return the color as "#RRGGBB" in upper case. Each component is 0...1;
// multiply by 255 and round. (Lesson 066)
func hex(red: Double, green: Double, blue: Double) -> String {
    todo()
}

// 16. Resolve the color in the environment given (Color.resolve(in:)), and
// return its hex string, as in challenge 15. (Lesson 066)
func hex(of color: Color, in environment: EnvironmentValues) -> String {
    todo()
}

// 17. Format a size in bytes the way the Storage row does, with
// `.byteCount(style: .file)` and the "en_US" locale: 1_250_000_000 gives
// "1.25 GB". (Lesson 067)
func storageText(_ bytes: Int64) -> String {
    todo()
}

struct FileItem: Equatable {
    var name: String
    var size: Int
}

// 18. The Sort by picker in a Menu offers "Name" (A to Z) and "Size" (largest
// first). Return the files sorted by the order given. (Lesson 068)
func sorted(_ files: [FileItem], by order: String) -> [FileItem] {
    todo()
}

// 19. Return how far along the work is, from 0 to 1, as a ProgressView would
// show it. Clamp to 0...1, and return 0 when the total is 0. (Lesson 069)
func fraction(done: Double, total: Double) -> Double {
    todo()
}

// 20. Where does the value sit in the gauge's range, from 0 to 1? 25 in
// 0...50 is 0.5. Clamp to 0...1. (Lesson 069)
func gaugePosition(_ value: Double, in range: ClosedRange<Double>) -> Double {
    todo()
}

struct SignUp {
    var username = ""
    var password = ""
    var acceptsTerms = false

    // 21. Return "At least 3 characters" when the username (trimmed of
    // spaces) is shorter than 3, "Letters and digits only" when it holds
    // anything else, or nil when it is fine. (Lesson 070)
    var usernameError: String? {
        todo()
    }

    // 22. Valid when the username has no error, the password has at least 8
    // characters including a digit, and the terms are accepted. (Lesson 070)
    var isValid: Bool {
        todo()
    }
}

// ---------------------------------------------------------------------------
// The checks for your answers. There is nothing to change below.
// ---------------------------------------------------------------------------

check(1, "pressedScale") {
    expect(pressedScale(isPressed: true), 0.9)
    expect(pressedScale(isPressed: false), 1)
}

check(2, "toggleState") {
    expect(toggleState([true, true]), "on")
    expect(toggleState([false, false]), "off")
    expect(toggleState([true, false, true]), "mixed")
    expect(toggleState([]), "off")
}

check(3, "flavorTitles") {
    expect(flavorTitles(), ["Vanilla", "Chocolate", "Strawberry"])
}

check(4, "selectedTitle") {
    expect(selectedTitle(titles: ["One", "Two", "Three"], tags: [1, 2, 3], selection: 2), "Two")
    expect(selectedTitle(titles: ["One", "Two"], tags: [1, 2], selection: 5), nil)
}

check(5, "snap") {
    expect(snap(21.3, in: 15...30, step: 0.5), 21.5, within: 0.0001)
    expect(snap(7.2, in: 0...10, step: 1), 7, within: 0.0001)
    expect(snap(42, in: 15...30, step: 0.5), 30, within: 0.0001)
    expect(snap(16.4, in: 15...30, step: 2), 17, within: 0.0001)
}

check(6, "stepped") {
    expect(stepped(2, by: 1, in: 1...8), 3)
    expect(stepped(8, by: 1, in: 1...8), 8)
    expect(stepped(1, by: -1, in: 1...8), 1)
    expect(stepped(5, by: -3, in: 1...8), 2)
}

check(7, "parsedNumber") {
    expect(parsedNumber("42", old: 30), 42)
    expect(parsedNumber(" 7 ", old: 30), 7)
    expect(parsedNumber("abc", old: 30), 30)
    expect(parsedNumber("4.5", old: 30), 30)
}

check(8, "euros") {
    expect(euros(4.5), "€4.50")
    expect(euros(1234), "€1,234.00")
}

check(9, "afterSubmit") {
    expect(afterSubmit(.email), .phone)
    expect(afterSubmit(.amount), .code)
    expect(afterSubmit(.code), nil)
}

check(10, "tidyEmail") {
    expect(tidyEmail("  Ada@Example.COM\n"), "ada@example.com")
}

check(11, "displayed") {
    expect(displayed("secret1", shown: true), "secret1")
    expect(displayed("abc", shown: false), "•••")
}

check(12, "counter") {
    expect(counter("Hello", limit: 200), ("5 / 200", false))
    expect(counter("Hello", limit: 3), ("5 / 3", true))
}

check(13, "nextNinetyDays") {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(identifier: "UTC")!
    let noon = calendar.date(from: DateComponents(year: 2026, month: 1, day: 10, hour: 12))!
    let range = nextNinetyDays(from: noon, calendar: calendar)
    expect(range.lowerBound, calendar.date(from: DateComponents(year: 2026, month: 1, day: 10))!)
    expect(range.upperBound, calendar.date(from: DateComponents(year: 2026, month: 4, day: 10))!)
}

check(14, "clamp") {
    let start = Date(timeIntervalSince1970: 1_000)
    let end = Date(timeIntervalSince1970: 2_000)
    expect(clamp(Date(timeIntervalSince1970: 500), to: start...end), start)
    expect(clamp(Date(timeIntervalSince1970: 1_500), to: start...end), Date(timeIntervalSince1970: 1_500))
    expect(clamp(Date(timeIntervalSince1970: 9_000), to: start...end), end)
}

check(15, "hex") {
    expect(hex(red: 1, green: 0.5, blue: 0), "#FF8000")
    expect(hex(red: 0, green: 0, blue: 0), "#000000")
    expect(hex(red: 0.2, green: 0.4, blue: 1), "#3366FF")
}

check(16, "hex(of:)") {
    let environment = EnvironmentValues()
    expect(hex(of: Color(red: 1, green: 0.5, blue: 0), in: environment), "#FF8000")
    expect(hex(of: .white, in: environment), "#FFFFFF")
}

check(17, "storageText") {
    expect(storageText(1_250_000_000), "1.25 GB")
    expect(storageText(2_000), "2 kB")
}

check(18, "sorted") {
    let files = [FileItem(name: "b.txt", size: 10), FileItem(name: "a.png", size: 300), FileItem(name: "c.pdf", size: 50)]
    expect(sorted(files, by: "Name").map(\.name), ["a.png", "b.txt", "c.pdf"])
    expect(sorted(files, by: "Size").map(\.name), ["a.png", "c.pdf", "b.txt"])
}

check(19, "fraction") {
    expect(fraction(done: 25, total: 50), 0.5, within: 0.0001)
    expect(fraction(done: 80, total: 50), 1, within: 0.0001)
    expect(fraction(done: -5, total: 50), 0, within: 0.0001)
    expect(fraction(done: 3, total: 0), 0, within: 0.0001)
}

check(20, "gaugePosition") {
    expect(gaugePosition(25, in: 0...50), 0.5, within: 0.0001)
    expect(gaugePosition(15, in: 10...30), 0.25, within: 0.0001)
    expect(gaugePosition(99, in: 0...50), 1, within: 0.0001)
}

check(21, "usernameError") {
    expect(SignUp(username: "ab").usernameError, "At least 3 characters")
    expect(SignUp(username: "  ab  ").usernameError, "At least 3 characters")
    expect(SignUp(username: "ada!").usernameError, "Letters and digits only")
    expect(SignUp(username: "ada99").usernameError, nil)
}

check(22, "isValid") {
    expect(SignUp(username: "ada", password: "password1", acceptsTerms: true).isValid, true)
    expect(SignUp(username: "ada", password: "password", acceptsTerms: true).isValid, false)
    expect(SignUp(username: "ada", password: "pass1", acceptsTerms: true).isValid, false)
    expect(SignUp(username: "ada", password: "password1", acceptsTerms: false).isValid, false)
    expect(SignUp(username: "a!", password: "password1", acceptsTerms: true).isValid, false)
}

finish()
