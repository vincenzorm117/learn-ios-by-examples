// Quiz 1: First app (lessons 001-008)
//
// Replace each todo() with your own code, then run: ./quiz 1
// Check just one challenge, such as number 3: ./quiz 1 3
// Worked answers: quiz_answers.swift, next to this file

import QuizSupport // todo(), check() and expect()
import SwiftUI
import UIKit

// 1. The host app is launched with arguments such as ["-lesson", "29"].
// Return the number after "-lesson", or nil if there is none or it is not a
// number. (Lesson 002)
func lessonNumber(from arguments: [String]) -> Int? {
    todo()
}

// 2. Turn launch arguments of the form "-name value" into a dictionary,
// without the dash. Skip anything that is not such a pair. (Lesson 002)
func launchSettings(_ arguments: [String]) -> [String: String] {
    todo()
}

// 3. Views are values. Return a copy of the badge with its number one
// higher, leaving the original as it was. (Lesson 003)
struct Badge: View {
    var number: Int
    var body: some View { Text("\(number)") }
}

@MainActor
func bumped(_ badge: Badge) -> Badge {
    todo()
}

// 4. Text-only modifiers return a Text. Return the title as a bold, italic
// Text, so that it can be stored as a Text. (Lesson 004)
func boldItalic(_ title: String) -> Text {
    todo()
}

// 5. Return Text("Hi") with padding and then a yellow background. The type
// of the result records every modifier. (Lesson 004)
@MainActor
func paddedHi() -> some View {
    todo()
}

// 6. Points to pixels: return how many pixels wide a view of this many
// points is, at this display scale. (Lesson 005)
func pixels(points: CGFloat, scale: CGFloat) -> Int {
    todo()
}

// 7. And back: return the width in points of an image this many pixels wide.
// (Lesson 005)
func points(pixels: Int, scale: CGFloat) -> CGFloat {
    todo()
}

// 8. Convert UIKit's size class to SwiftUI's, or nil for .unspecified.
// (Lesson 005)
func swiftUISizeClass(_ sizeClass: UIUserInterfaceSizeClass) -> UserInterfaceSizeClass? {
    todo()
}

// 9. An iPhone held upright is compact wide and regular tall. Return true
// for exactly that pair. (Lesson 005)
func isUprightPhone(horizontal: UserInterfaceSizeClass?, vertical: UserInterfaceSizeClass?) -> Bool {
    todo()
}

// 10. Make a UITraitCollection with dark mode and the given display scale.
// (Lessons 005 and 007)
func darkTraits(scale: CGFloat) -> UITraitCollection {
    todo()
}

// 11. Return the part of the screen inside the safe area, as a rectangle.
// (Lesson 006)
func safeRect(screen: CGSize, insets: UIEdgeInsets) -> CGRect {
    todo()
}

// 12. Does a view with this frame sit fully inside the safe area?
// (Lesson 006)
func isFullyVisible(_ frame: CGRect, screen: CGSize, insets: UIEdgeInsets) -> Bool {
    todo()
}

// 13. Return UIColor.label as it looks in dark mode: resolve it for dark
// traits. (Lesson 007)
func labelInDark() -> UIColor {
    todo()
}

// 14. Make a dynamic UIColor that is `light` in light mode and `dark` in dark
// mode. (Lesson 007)
func dynamicColor(light: UIColor, dark: UIColor) -> UIColor {
    todo()
}

// 15. Convert UIKit's interface style to SwiftUI's ColorScheme, or nil when
// it is .unspecified. (Lesson 007)
func colorScheme(for style: UIUserInterfaceStyle) -> ColorScheme? {
    todo()
}

// 16. Return Color.primary resolved in an environment with the given color
// scheme. (Lesson 007)
func resolvedPrimary(in scheme: ColorScheme) -> Color.Resolved {
    todo()
}

// ---------------------------------------------------------------------------
// The checks for your answers. There is nothing to change below.
// ---------------------------------------------------------------------------

check(1, "lessonNumber") {
    expect(lessonNumber(from: ["-lesson", "29"]), 29)
    expect(lessonNumber(from: ["-AppleLanguages", "(fr)", "-lesson", "7"]), 7)
    expect(lessonNumber(from: ["-lesson"]), nil)
    expect(lessonNumber(from: ["-lesson", "seven"]), nil)
    expect(lessonNumber(from: []), nil)
}

check(2, "launchSettings") {
    expect(launchSettings(["-lesson", "29", "-theme", "dark"]), ["lesson": "29", "theme": "dark"])
    expect(launchSettings(["-verbose", "-lesson", "3"]), ["lesson": "3"])
    expect(launchSettings([]), [:])
}

check(3, "bumped") {
    let original = Badge(number: 4)
    let copy = bumped(original)
    expect(copy.number, 5)
    expect(original.number, 4)
}

check(4, "boldItalic") {
    let text = boldItalic("Title")
    let description = String(describing: text)
    expect(description.contains("Title"), "the text should be \"Title\"")
    expect(description.contains("Bold"), "the text should be bold")
    expect(description.contains("italic"), "the text should be italic")
}

// Makes a view and returns the name of its type.
func typeName<V>(_ make: () -> V) -> String {
    let view = make()
    return String(describing: type(of: view))
}

check(5, "paddedHi") {
    let name = typeName(paddedHi)
    expect(name.hasPrefix("ModifiedContent<ModifiedContent<Text, _PaddingLayout>"), "padding should come first, got \(name)")
    expect(name.contains("_BackgroundStyleModifier<Color>"), "then a background color, got \(name)")
}

check(6, "pixels") {
    expect(pixels(points: 402, scale: 3), 1206)
    expect(pixels(points: 375, scale: 2), 750)
}

check(7, "points") {
    expect(points(pixels: 1206, scale: 3), 402)
    expect(points(pixels: 300, scale: 2), 150)
}

check(8, "swiftUISizeClass") {
    expect(swiftUISizeClass(.compact), .compact)
    expect(swiftUISizeClass(.regular), .regular)
    expect(swiftUISizeClass(.unspecified), nil)
}

check(9, "isUprightPhone") {
    expect(isUprightPhone(horizontal: .compact, vertical: .regular), true)
    expect(isUprightPhone(horizontal: .compact, vertical: .compact), false)
    expect(isUprightPhone(horizontal: .regular, vertical: .regular), false)
    expect(isUprightPhone(horizontal: nil, vertical: .regular), false)
}

check(10, "darkTraits") {
    let traits = darkTraits(scale: 2)
    expect(traits.userInterfaceStyle == .dark, "the style should be dark")
    expect(traits.displayScale, 2)
}

check(11, "safeRect") {
    let insets = UIEdgeInsets(top: 62, left: 0, bottom: 34, right: 0)
    expect(safeRect(screen: CGSize(width: 402, height: 874), insets: insets),
           CGRect(x: 0, y: 62, width: 402, height: 778))
}

check(12, "isFullyVisible") {
    let screen = CGSize(width: 402, height: 874)
    let insets = UIEdgeInsets(top: 62, left: 0, bottom: 34, right: 0)
    expect(isFullyVisible(CGRect(x: 16, y: 100, width: 200, height: 44), screen: screen, insets: insets), true)
    expect(isFullyVisible(CGRect(x: 16, y: 20, width: 200, height: 44), screen: screen, insets: insets), false)
    expect(isFullyVisible(CGRect(x: 16, y: 820, width: 200, height: 44), screen: screen, insets: insets), false)
}

check(13, "labelInDark") {
    var white: CGFloat = 0
    var alpha: CGFloat = 0
    labelInDark().getWhite(&white, alpha: &alpha)
    expect(Double(white), 1, within: 0.01)
}

check(14, "dynamicColor") {
    let color = dynamicColor(light: .white, dark: .black)
    expect(color.resolvedColor(with: UITraitCollection(userInterfaceStyle: .light)), UIColor.white)
    expect(color.resolvedColor(with: UITraitCollection(userInterfaceStyle: .dark)), UIColor.black)
}

check(15, "colorScheme") {
    expect(colorScheme(for: .light), .light)
    expect(colorScheme(for: .dark), .dark)
    expect(colorScheme(for: .unspecified), nil)
}

check(16, "resolvedPrimary") {
    expect(Double(resolvedPrimary(in: .dark).red), 1, within: 0.01)
    expect(Double(resolvedPrimary(in: .light).red), 0, within: 0.01)
}

finish()
