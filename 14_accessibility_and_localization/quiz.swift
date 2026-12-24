// Quiz 14: Accessibility and localization (lessons 177-184)
//
// Replace each todo() with your own code, then run: ./quiz 14
// Check just one challenge, such as number 3: ./quiz 14 3
// Worked answers: quiz_answers.swift, next to this file

import QuizSupport // todo(), check() and expect()
import SwiftUI
import UIKit

// 1. The accessibility value for a star rating: "3 out of 5 stars".
// (Lesson 177)
func ratingValue(_ rating: Int, outOf maximum: Int) -> String {
    todo()
}

// 2. The label and value for a favourite button: the label is always
// "Favorite", and the value is "On" or "Off". (Lesson 177)
func favoriteLabelAndValue(isOn: Bool) -> (String, String) {
    todo()
}

// 3. Swiping up or down on an adjustable element: change the value by one
// in the given direction, staying inside the range. (Lesson 178)
func adjusted(_ value: Int, _ direction: AccessibilityAdjustmentDirection, in range: ClosedRange<Int>) -> Int {
    todo()
}

// 4. UIKit's version of traits: a row that is a button, plus .header when
// it's a header and .selected when it's selected. (Lesson 178)
func rowTraits(isHeader: Bool, isSelected: Bool) -> UIAccessibilityTraits {
    todo()
}

// 5. Should a row switch to a vertical layout? Yes at the accessibility
// sizes. (Lesson 179)
func usesVerticalLayout(_ size: DynamicTypeSize) -> Bool {
    todo()
}

// 6. Keep a text size no bigger than a maximum, the way
// .dynamicTypeSize(...maximum) does. DynamicTypeSize is Comparable.
// (Lesson 179)
func limited(_ size: DynamicTypeSize, to maximum: DynamicTypeSize) -> DynamicTypeSize {
    todo()
}

// 7. UIKit's @ScaledMetric: scale a number for a text size category with
// UIFontMetrics for the body style. Make a UITraitCollection with
// preferredContentSizeCategory and pass it to scaledValue(for:compatibleWith:).
// (Lesson 179)
func scaled(_ value: CGFloat, for category: UIContentSizeCategory) -> CGFloat {
    todo()
}

// 8. How long a "grow" animation should last: 0.6 seconds normally, and 0
// (no animation) when Reduce Motion is on. (Lesson 180)
func growDuration(reduceMotion: Bool) -> Double {
    todo()
}

// 9. The symbol to show beside a status colour: nil normally, or
// "checkmark" / "xmark" when the user asks not to rely on colour.
// (Lesson 180)
func statusSymbol(ok: Bool, differentiateWithoutColor: Bool) -> String? {
    todo()
}

// 10. The opacity for secondary text: 1 with increased contrast, 0.6 with
// standard contrast. (Lesson 180)
func secondaryOpacity(_ contrast: ColorSchemeContrast) -> Double {
    todo()
}

// 11. What .combine reads: the children's labels joined with ", ",
// leaving out empty ones. (Lesson 181)
func combinedLabel(_ labels: [String]) -> String {
    todo()
}

// 12. Look up "Welcome back, NAME!" with String(localized:). With no
// translation, you get the English text back. (Lesson 182)
func welcome(_ name: String) -> String {
    todo()
}

// 13. The key a LocalizedStringResource will look up. (Lesson 182)
func key(of resource: LocalizedStringResource) -> String {
    todo()
}

// 14. "1 file", "2 files" and so on, with automatic grammar agreement: make
// an AttributedString(localized:) from "^[\(count) file](inflect: true)",
// then turn its characters into a String. (Lesson 183)
func fileCount(_ count: Int) -> String {
    todo()
}

// 15. An amount in euros, formatted for a locale such as "de_DE". (Lesson 183)
func euros(_ amount: Decimal, localeID: String) -> String {
    todo()
}

// 16. A list such as "apples, pears, and plums", for a locale. (Lesson 183)
func listText(_ items: [String], localeID: String) -> String {
    todo()
}

// 17. Which way a language's text runs, from its code ("ar", "en"...).
// Locale.Language has a characterDirection. (Lesson 184)
func direction(ofLanguage code: String) -> Locale.LanguageDirection {
    todo()
}

// 18. Where does a 100-point-wide view start (its minX) inside a container
// 300 points wide, with a leading margin of 20? (Lesson 184)
func leadingX(rightToLeft: Bool) -> CGFloat {
    todo()
}

// 19. Check it with Auto Layout: put a label in a 300 x 100 container,
// with its leading anchor 20 points in and a width of 100. Force the
// container's semanticContentAttribute to right-to-left when asked, lay
// it out, and return the label's frame.minX. (Lesson 184)
@MainActor
func labelMinX(rightToLeft: Bool) -> CGFloat {
    todo()
}

// ---------------------------------------------------------------------------
// The checks for your answers. There is nothing to change below.
// ---------------------------------------------------------------------------

check(1, "ratingValue") {
    expect(ratingValue(3, outOf: 5), "3 out of 5 stars")
    expect(ratingValue(10, outOf: 10), "10 out of 10 stars")
}

check(2, "favoriteLabelAndValue") {
    expect(favoriteLabelAndValue(isOn: true), ("Favorite", "On"))
    expect(favoriteLabelAndValue(isOn: false), ("Favorite", "Off"))
}

check(3, "adjusted") {
    expect(adjusted(5, .increment, in: 0...10), 6)
    expect(adjusted(5, .decrement, in: 0...10), 4)
    expect(adjusted(10, .increment, in: 0...10), 10)
    expect(adjusted(0, .decrement, in: 0...10), 0)
}

check(4, "rowTraits") {
    expect(rowTraits(isHeader: false, isSelected: false), .button)
    expect(rowTraits(isHeader: true, isSelected: false), [.button, .header])
    expect(rowTraits(isHeader: true, isSelected: true), [.button, .header, .selected])
}

check(5, "usesVerticalLayout") {
    expect(usesVerticalLayout(.large), false)
    expect(usesVerticalLayout(.xxxLarge), false)
    expect(usesVerticalLayout(.accessibility1), true)
}

check(6, "limited") {
    expect(limited(.accessibility3, to: .xxxLarge), .xxxLarge)
    expect(limited(.small, to: .xxxLarge), .small)
}

check(7, "scaled") {
    expect(Double(scaled(40, for: .large)), 40, within: 0.01)
    expect(scaled(40, for: .extraSmall) < 40, "smaller text should scale it down")
    expect(scaled(40, for: .accessibilityExtraExtraExtraLarge) > 80, "the biggest size should more than double it")
}

check(8, "growDuration") {
    expect(growDuration(reduceMotion: false), 0.6)
    expect(growDuration(reduceMotion: true), 0)
}

check(9, "statusSymbol") {
    expect(statusSymbol(ok: true, differentiateWithoutColor: false), nil)
    expect(statusSymbol(ok: true, differentiateWithoutColor: true), "checkmark")
    expect(statusSymbol(ok: false, differentiateWithoutColor: true), "xmark")
}

check(10, "secondaryOpacity") {
    expect(secondaryOpacity(.increased), 1)
    expect(secondaryOpacity(.standard), 0.6)
}

check(11, "combinedLabel") {
    expect(combinedLabel(["LHR", "", "JFK", "On time"]), "LHR, JFK, On time")
    expect(combinedLabel([]), "")
}

check(12, "welcome") {
    expect(welcome("Sam"), "Welcome back, Sam!")
}

check(13, "key") {
    expect(key(of: LocalizedStringResource("Good morning")), "Good morning")
}

check(14, "fileCount") {
    expect(fileCount(1), "1 file")
    expect(fileCount(2), "2 files")
    expect(fileCount(0), "0 files")
}

check(15, "euros") {
    expect(euros(1234.5, localeID: "en_US"), "€1,234.50")
    expect(euros(1234.5, localeID: "de_DE"), "1.234,50\u{A0}€")
}

check(16, "listText") {
    expect(listText(["apples", "pears", "plums"], localeID: "en_US"), "apples, pears, and plums")
    expect(listText(["pommes", "poires"], localeID: "fr_FR"), "pommes et poires")
}

check(17, "direction") {
    expect(direction(ofLanguage: "ar"), .rightToLeft)
    expect(direction(ofLanguage: "he"), .rightToLeft)
    expect(direction(ofLanguage: "en"), .leftToRight)
}

check(18, "leadingX") {
    expect(leadingX(rightToLeft: false), 20)
    expect(leadingX(rightToLeft: true), 180)
}

check(19, "labelMinX") {
    expect(labelMinX(rightToLeft: false), 20)
    expect(labelMinX(rightToLeft: true), 180)
}

finish()
