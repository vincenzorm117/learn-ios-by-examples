// Worked answers for quiz 2: Views and modifiers
//
// There is often more than one good answer. If the checks pass, yours is fine.

import SwiftUI
import UIKit

// 1. Text renders Markdown in a literal. Return the plain characters that a
// Markdown string shows, without the stars and backticks. Use
// AttributedString(markdown:). (Lesson 009)
func plainText(fromMarkdown markdown: String) -> String {
    guard let attributed = try? AttributedString(markdown: markdown) else { return markdown }
    return String(attributed.characters)
}

// 2. Format a price in euros for the en_US locale, as
// Text(price, format: .currency(code: "EUR")) would there. (Lesson 009)
func euros(_ price: Double) -> String {
    price.formatted(.currency(code: "EUR").locale(Locale(identifier: "en_US")))
}

// 3. Return the point size of the body text style at a given text size
// setting. UIFont.preferredFont(forTextStyle:compatibleWith:) knows.
// (Lesson 010)
func bodySize(at category: UIContentSizeCategory) -> CGFloat {
    let traits = UITraitCollection(preferredContentSizeCategory: category)
    return UIFont.preferredFont(forTextStyle: .body, compatibleWith: traits).pointSize
}

// 4. A layout should switch to a column at the accessibility sizes. Return
// true for those. (Lesson 010)
func needsColumn(_ size: DynamicTypeSize) -> Bool {
    size.isAccessibilitySize
}

// 5. Is this the name of a real SF Symbol? UIImage(systemName:) returns nil
// for a wrong name. (Lesson 011)
func symbolExists(_ name: String) -> Bool {
    UIImage(systemName: name) != nil
}

// 6. Turn a hex string such as "#FF8000" or "FF8000" into a Color, or nil if
// it is not six hex digits. (Lesson 012)
func color(hex: String) -> Color? {
    let digits = hex.hasPrefix("#") ? String(hex.dropFirst()) : hex
    guard digits.count == 6, let value = UInt32(digits, radix: 16) else { return nil }
    return Color(red: Double((value >> 16) & 0xFF) / 255,
                 green: Double((value >> 8) & 0xFF) / 255,
                 blue: Double(value & 0xFF) / 255)
}

// 7. Return the opacity of `color.opacity(amount)` once resolved. Resolve a
// Color with .resolve(in: EnvironmentValues()). (Lesson 012)
func resolvedOpacity(of color: Color, amount: Double) -> Float {
    color.opacity(amount).resolve(in: EnvironmentValues()).opacity
}

// 8. Give a button its role from its title: "Delete" and "Remove" are
// destructive, "Cancel" is cancel, anything else has no role. (Lesson 013)
func role(forTitle title: String) -> ButtonRole? {
    switch title {
    case "Delete", "Remove": .destructive
    case "Cancel": .cancel
    default: nil
    }
}

// 9. Return the path of a triangle with its point at the top middle of the
// rectangle and its base along the bottom. (Lesson 015)
func trianglePath(in rect: CGRect) -> Path {
    var path = Path()
    path.move(to: CGPoint(x: rect.midX, y: rect.minY))
    path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
    path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
    path.closeSubpath()
    return path
}

// 10. A Circle in a rectangle that is not square draws in the middle, as big
// as the shorter side allows. Return the bounding box of its path.
// (Lesson 015)
func circleBounds(in rect: CGRect) -> CGRect {
    Circle().path(in: rect).boundingRect
}

// 11. Would a tap at this point land inside a capsule of this size? Use the
// capsule's path. (Lessons 015 and 017)
func capsuleContains(_ point: CGPoint, size: CGSize) -> Bool {
    Capsule().path(in: CGRect(origin: .zero, size: size)).contains(point)
}

// 12. Return the initials of a name, for an avatar view: "Ada Lovelace"
// gives "AL". (Lesson 019)
func initials(_ name: String) -> String {
    name.split(separator: " ").compactMap(\.first).map(String.init).joined()
}

// 13. Show a badge only when the count is above 0. Mark the function
// @ViewBuilder and use an `if` with no else: its result is an optional Text.
// (Lesson 020)
@MainActor @ViewBuilder
func badge(count: Int) -> Text? {
    if count > 0 {
        Text("\(count)")
    }
}

// 14. Show an Image of "checkmark" when done, and Text("...") when not.
// Mark the function @ViewBuilder and use if/else: the result is a
// _ConditionalContent that holds one branch or the other. (Lessons 020 and
// 022)
@MainActor @ViewBuilder
func status(done: Bool) -> _ConditionalContent<Image, Text> {
    if done {
        Image(systemName: "checkmark")
    } else {
        Text("...")
    }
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
    text.modifier(Highlight())
}

// 16. Make Fruit Identifiable, using its name as its id, so that ForEach
// can use it without an id: argument. (Lesson 023)
struct Fruit: Identifiable {
    let name: String
    var id: String {
        name
    }
}

// 17. Number the items for a list built with ForEach and enumerated():
// ["a", "b"] gives ["1. a", "2. b"]. (Lesson 023)
func numbered(_ items: [String]) -> [String] {
    items.enumerated().map { "\($0.offset + 1). \($0.element)" }
}

// 18. Choose the glass for a floating button: .clear over a photo, .regular
// otherwise; tinted with the tint color if there is one; and always
// interactive. (Lesson 024)
func buttonGlass(overPhoto: Bool, tint: Color?) -> Glass {
    (overPhoto ? Glass.clear : Glass.regular).tint(tint).interactive()
}
