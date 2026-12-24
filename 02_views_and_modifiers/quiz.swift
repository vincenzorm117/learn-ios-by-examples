// Quiz 2: Views and modifiers (lessons 009-024)
//
// Replace each todo() with your own code, then run: ./quiz 2
// Check just one challenge, such as number 3: ./quiz 2 3
// Worked answers: quiz_answers.swift, next to this file

import QuizSupport // todo(), check() and expect()
import SwiftUI
import UIKit

// 1. Text renders Markdown in a literal. Return the plain characters that a
// Markdown string shows, without the stars and backticks. Use
// AttributedString(markdown:). (Lesson 009)
func plainText(fromMarkdown markdown: String) -> String {
    todo()
}

// 2. Format a price in euros for the en_US locale, as
// Text(price, format: .currency(code: "EUR")) would there. (Lesson 009)
func euros(_ price: Double) -> String {
    todo()
}

// 3. Return the point size of the body text style at a given text size
// setting. UIFont.preferredFont(forTextStyle:compatibleWith:) knows.
// (Lesson 010)
func bodySize(at category: UIContentSizeCategory) -> CGFloat {
    todo()
}

// 4. A layout should switch to a column at the accessibility sizes. Return
// true for those. (Lesson 010)
func needsColumn(_ size: DynamicTypeSize) -> Bool {
    todo()
}

// 5. Is this the name of a real SF Symbol? UIImage(systemName:) returns nil
// for a wrong name. (Lesson 011)
func symbolExists(_ name: String) -> Bool {
    todo()
}

// 6. Turn a hex string such as "#FF8000" or "FF8000" into a Color, or nil if
// it is not six hex digits. (Lesson 012)
func color(hex: String) -> Color? {
    todo()
}

// 7. Return the opacity of `color.opacity(amount)` once resolved. Resolve a
// Color with .resolve(in: EnvironmentValues()). (Lesson 012)
func resolvedOpacity(of color: Color, amount: Double) -> Float {
    todo()
}

// 8. Give a button its role from its title: "Delete" and "Remove" are
// destructive, "Cancel" is cancel, anything else has no role. (Lesson 013)
func role(forTitle title: String) -> ButtonRole? {
    todo()
}

// 9. Return the path of a triangle with its point at the top middle of the
// rectangle and its base along the bottom. (Lesson 015)
func trianglePath(in rect: CGRect) -> Path {
    todo()
}

// 10. A Circle in a rectangle that is not square draws in the middle, as big
// as the shorter side allows. Return the bounding box of its path.
// (Lesson 015)
func circleBounds(in rect: CGRect) -> CGRect {
    todo()
}

// 11. Would a tap at this point land inside a capsule of this size? Use the
// capsule's path. (Lessons 015 and 017)
func capsuleContains(_ point: CGPoint, size: CGSize) -> Bool {
    todo()
}

// 12. Return the initials of a name, for an avatar view: "Ada Lovelace"
// gives "AL". (Lesson 019)
func initials(_ name: String) -> String {
    todo()
}

// 13. Show a badge only when the count is above 0. Mark the function
// @ViewBuilder and use an `if` with no else: its result is an optional Text.
// (Lesson 020)
@MainActor
func badge(count: Int) -> Text? {
    todo()
}

// 14. Show an Image of "checkmark" when done, and Text("...") when not.
// Mark the function @ViewBuilder and use if/else: the result is a
// _ConditionalContent that holds one branch or the other. (Lessons 020 and
// 022)
@MainActor
func status(done: Bool) -> _ConditionalContent<Image, Text> {
    todo()
}

// 15. A ViewModifier that we use in the next challenge.
struct Highlight: ViewModifier {
    func body(content: Content) -> some View {
        content.padding(4).background(.yellow)
    }
}

// Apply Highlight to the text with .modifier. (Lesson 021)
@MainActor
func highlighted(_ text: Text) -> ModifiedContent<Text, Highlight> {
    todo()
}

// 16. Make Fruit Identifiable, using its name as its id, so that ForEach
// can use it without an id: argument. (Lesson 023)
struct Fruit: Identifiable {
    let name: String
    var id: String {
        todo()
    }
}

// 17. Number the items for a list built with ForEach and enumerated():
// ["a", "b"] gives ["1. a", "2. b"]. (Lesson 023)
func numbered(_ items: [String]) -> [String] {
    todo()
}

// 18. Choose the glass for a floating button: .clear over a photo, .regular
// otherwise; tinted with the tint color if there is one; and always
// interactive. (Lesson 024)
func buttonGlass(overPhoto: Bool, tint: Color?) -> Glass {
    todo()
}

// ---------------------------------------------------------------------------
// The checks for your answers. There is nothing to change below.
// ---------------------------------------------------------------------------

check(1, "plainText") {
    expect(plainText(fromMarkdown: "**bold** and *italic*"), "bold and italic")
    expect(plainText(fromMarkdown: "use `print`"), "use print")
    expect(plainText(fromMarkdown: "plain"), "plain")
}

check(2, "euros") {
    expect(euros(1234.5), "€1,234.50")
    expect(euros(0), "€0.00")
}

check(3, "bodySize") {
    expect(bodySize(at: .large), 17)
    expect(bodySize(at: .extraSmall), 14)
    expect(bodySize(at: .extraExtraExtraLarge), 23)
}

check(4, "needsColumn") {
    expect(needsColumn(.large), false)
    expect(needsColumn(.xxxLarge), false)
    expect(needsColumn(.accessibility1), true)
    expect(needsColumn(.accessibility5), true)
}

check(5, "symbolExists") {
    expect(symbolExists("star.fill"), true)
    expect(symbolExists("heart"), true)
    expect(symbolExists("star.filled"), false)
}

check(6, "color") {
    let orange = color(hex: "#FF8000")?.resolve(in: EnvironmentValues())
    expect(orange != nil, "\"#FF8000\" should make a color")
    if let orange {
        expect(Double(orange.red), 1, within: 0.01)
        expect(Double(orange.green), 0.502, within: 0.01) // 0x80 / 255
        expect(Double(orange.blue), 0, within: 0.01)
    }
    expect(color(hex: "00FF00") != nil, "\"00FF00\" should make a color")
    expect(color(hex: "#FF80") == nil, "\"#FF80\" is too short")
    expect(color(hex: "#GG8000") == nil, "\"#GG8000\" is not hex")
}

check(7, "resolvedOpacity") {
    expect(Double(resolvedOpacity(of: .blue, amount: 0.5)), 0.5, within: 0.001)
    expect(Double(resolvedOpacity(of: .red, amount: 1)), 1, within: 0.001)
}

check(8, "role") {
    expect(role(forTitle: "Delete"), .destructive)
    expect(role(forTitle: "Remove"), .destructive)
    expect(role(forTitle: "Cancel"), .cancel)
    expect(role(forTitle: "Save"), nil)
}

check(9, "trianglePath") {
    let path = trianglePath(in: CGRect(x: 0, y: 0, width: 100, height: 80))
    expect(path.boundingRect, CGRect(x: 0, y: 0, width: 100, height: 80))
    expect(path.contains(CGPoint(x: 50, y: 70)), "the middle of the base is inside")
    expect(!path.contains(CGPoint(x: 5, y: 5)), "the top left corner is outside")
    expect(!path.contains(CGPoint(x: 95, y: 5)), "the top right corner is outside")
}

check(10, "circleBounds") {
    expect(circleBounds(in: CGRect(x: 0, y: 0, width: 100, height: 50)), CGRect(x: 25, y: 0, width: 50, height: 50))
    expect(circleBounds(in: CGRect(x: 0, y: 0, width: 40, height: 40)), CGRect(x: 0, y: 0, width: 40, height: 40))
}

check(11, "capsuleContains") {
    let size = CGSize(width: 200, height: 50)
    expect(capsuleContains(CGPoint(x: 100, y: 25), size: size), true)
    expect(capsuleContains(CGPoint(x: 2, y: 2), size: size), false)
    expect(capsuleContains(CGPoint(x: 10, y: 25), size: size), true)
}

check(12, "initials") {
    expect(initials("Ada Lovelace"), "AL")
    expect(initials("Grace Brewster Hopper"), "GBH")
    expect(initials("Plato"), "P")
}

check(13, "badge") {
    expect(badge(count: 0) == nil, "no badge for 0")
    expect(badge(count: 3) != nil, "a badge for 3")
}

check(14, "status") {
    expect(String(describing: status(done: true)).contains("trueContent"), "done should show the first branch")
    expect(String(describing: status(done: false)).contains("falseContent"), "not done should show the second branch")
}

check(15, "highlighted") {
    let view = highlighted(Text("Hi"))
    expect(String(describing: view.content).contains("Hi"), "the content should be the text")
}

check(16, "Fruit") {
    expect(Fruit(name: "apple").id, "apple")
    expect(Fruit(name: "pear").id, "pear")
}

check(17, "numbered") {
    expect(numbered(["a", "b", "c"]), ["1. a", "2. b", "3. c"])
    expect(numbered([]), [])
}

check(18, "buttonGlass") {
    expect(buttonGlass(overPhoto: true, tint: nil) == Glass.clear.interactive(), "over a photo: clear and interactive")
    expect(buttonGlass(overPhoto: false, tint: .blue) == Glass.regular.tint(.blue).interactive(), "regular, tinted blue, interactive")
}

finish()
