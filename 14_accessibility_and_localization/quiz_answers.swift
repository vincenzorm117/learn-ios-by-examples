// Worked answers for quiz 14: Accessibility and localization
//
// There is often more than one good answer. If the checks pass, yours is fine.

import QuizSupport // todo(), check() and expect()
import SwiftUI
import UIKit

// 1. The accessibility value for a star rating: "3 out of 5 stars".
// (Lesson 177)
func ratingValue(_ rating: Int, outOf maximum: Int) -> String {
    "\(rating) out of \(maximum) stars"
}

// 2. The label and value for a favourite button: the label is always
// "Favorite", and the value is "On" or "Off". (Lesson 177)
func favoriteLabelAndValue(isOn: Bool) -> (String, String) {
    ("Favorite", isOn ? "On" : "Off")
}

// 3. Swiping up or down on an adjustable element: change the value by one
// in the given direction, staying inside the range. (Lesson 178)
func adjusted(_ value: Int, _ direction: AccessibilityAdjustmentDirection, in range: ClosedRange<Int>) -> Int {
    switch direction {
    case .increment: min(value + 1, range.upperBound)
    case .decrement: max(value - 1, range.lowerBound)
    @unknown default: value
    }
}

// 4. UIKit's version of traits: a row that is a button, plus .header when
// it's a header and .selected when it's selected. (Lesson 178)
func rowTraits(isHeader: Bool, isSelected: Bool) -> UIAccessibilityTraits {
    var traits: UIAccessibilityTraits = .button
    if isHeader { traits.insert(.header) }
    if isSelected { traits.insert(.selected) }
    return traits
}

// 5. Should a row switch to a vertical layout? Yes at the accessibility
// sizes. (Lesson 179)
func usesVerticalLayout(_ size: DynamicTypeSize) -> Bool {
    size.isAccessibilitySize
}

// 6. Keep a text size no bigger than a maximum, the way
// .dynamicTypeSize(...maximum) does. DynamicTypeSize is Comparable.
// (Lesson 179)
func limited(_ size: DynamicTypeSize, to maximum: DynamicTypeSize) -> DynamicTypeSize {
    min(size, maximum)
}

// 7. UIKit's @ScaledMetric: scale a number for a text size category with
// UIFontMetrics for the body style. Make a UITraitCollection with
// preferredContentSizeCategory and pass it to scaledValue(for:compatibleWith:).
// (Lesson 179)
func scaled(_ value: CGFloat, for category: UIContentSizeCategory) -> CGFloat {
    let traits = UITraitCollection(preferredContentSizeCategory: category)
    return UIFontMetrics(forTextStyle: .body).scaledValue(for: value, compatibleWith: traits)
}

// 8. How long a "grow" animation should last: 0.6 seconds normally, and 0
// (no animation) when Reduce Motion is on. (Lesson 180)
func growDuration(reduceMotion: Bool) -> Double {
    reduceMotion ? 0 : 0.6
}

// 9. The symbol to show beside a status colour: nil normally, or
// "checkmark" / "xmark" when the user asks not to rely on colour.
// (Lesson 180)
func statusSymbol(ok: Bool, differentiateWithoutColor: Bool) -> String? {
    guard differentiateWithoutColor else { return nil }
    return ok ? "checkmark" : "xmark"
}

// 10. The opacity for secondary text: 1 with increased contrast, 0.6 with
// standard contrast. (Lesson 180)
func secondaryOpacity(_ contrast: ColorSchemeContrast) -> Double {
    contrast == .increased ? 1 : 0.6
}

// 11. What .combine reads: the children's labels joined with ", ",
// leaving out empty ones. (Lesson 181)
func combinedLabel(_ labels: [String]) -> String {
    labels.filter { !$0.isEmpty }.joined(separator: ", ")
}

// 12. Look up "Welcome back, NAME!" with String(localized:). With no
// translation, you get the English text back. (Lesson 182)
func welcome(_ name: String) -> String {
    String(localized: "Welcome back, \(name)!")
}

// 13. The key a LocalizedStringResource will look up. (Lesson 182)
func key(of resource: LocalizedStringResource) -> String {
    resource.key
}

// 14. "1 file", "2 files" and so on, with automatic grammar agreement: make
// an AttributedString(localized:) from "^[\(count) file](inflect: true)",
// then turn its characters into a String. (Lesson 183)
func fileCount(_ count: Int) -> String {
    String(AttributedString(localized: "^[\(count) file](inflect: true)").characters)
}

// 15. An amount in euros, formatted for a locale such as "de_DE". (Lesson 183)
func euros(_ amount: Decimal, localeID: String) -> String {
    amount.formatted(.currency(code: "EUR").locale(Locale(identifier: localeID)))
}

// 16. A list such as "apples, pears, and plums", for a locale. (Lesson 183)
func listText(_ items: [String], localeID: String) -> String {
    items.formatted(.list(type: .and).locale(Locale(identifier: localeID)))
}

// 17. Which way a language's text runs, from its code ("ar", "en"...).
// Locale.Language has a characterDirection. (Lesson 184)
func direction(ofLanguage code: String) -> Locale.LanguageDirection {
    Locale.Language(identifier: code).characterDirection
}

// 18. Where does a 100-point-wide view start (its minX) inside a container
// 300 points wide, with a leading margin of 20? (Lesson 184)
func leadingX(rightToLeft: Bool) -> CGFloat {
    rightToLeft ? 300 - 20 - 100 : 20
}

// 19. Check it with Auto Layout: put a label in a 300 x 100 container,
// with its leading anchor 20 points in and a width of 100. Force the
// container's semanticContentAttribute to right-to-left when asked, lay
// it out, and return the label's frame.minX. (Lesson 184)
@MainActor
func labelMinX(rightToLeft: Bool) -> CGFloat {
    let container = UIView(frame: CGRect(x: 0, y: 0, width: 300, height: 100))
    container.semanticContentAttribute = rightToLeft ? .forceRightToLeft : .forceLeftToRight
    let label = UILabel()
    label.translatesAutoresizingMaskIntoConstraints = false
    container.addSubview(label)
    NSLayoutConstraint.activate([
        label.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 20),
        label.widthAnchor.constraint(equalToConstant: 100),
        label.topAnchor.constraint(equalTo: container.topAnchor),
    ])
    container.layoutIfNeeded()
    return label.frame.minX
}
