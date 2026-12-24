// Worked answers for quiz 1: First app
//
// There is often more than one good answer. If the checks pass, yours is fine.

import SwiftUI
import UIKit

// 1. The host app is launched with arguments such as ["-lesson", "29"].
// Return the number after "-lesson", or nil if there is none or it is not a
// number. (Lesson 002)
func lessonNumber(from arguments: [String]) -> Int? {
    guard let index = arguments.firstIndex(of: "-lesson"), index + 1 < arguments.count else {
        return nil
    }
    return Int(arguments[index + 1])
}

// 2. Turn launch arguments of the form "-name value" into a dictionary,
// without the dash. Skip anything that is not such a pair. (Lesson 002)
func launchSettings(_ arguments: [String]) -> [String: String] {
    var settings: [String: String] = [:]
    var i = 0
    while i + 1 < arguments.count {
        if arguments[i].hasPrefix("-") && !arguments[i + 1].hasPrefix("-") {
            settings[String(arguments[i].dropFirst())] = arguments[i + 1]
            i += 2
        } else {
            i += 1
        }
    }
    return settings
}

// 3. Views are values. Return a copy of the badge with its number one
// higher, leaving the original as it was. (Lesson 003)
struct Badge: View {
    var number: Int
    var body: some View { Text("\(number)") }
}

@MainActor
func bumped(_ badge: Badge) -> Badge {
    var copy = badge
    copy.number += 1
    return copy
}

// 4. Text-only modifiers return a Text. Return the title as a bold, italic
// Text, so that it can be stored as a Text. (Lesson 004)
func boldItalic(_ title: String) -> Text {
    Text(title).bold().italic()
}

// 5. Return Text("Hi") with padding and then a yellow background. The type
// of the result records every modifier. (Lesson 004)
@MainActor
func paddedHi() -> some View {
    Text("Hi").padding().background(.yellow)
}

// 6. Points to pixels: return how many pixels wide a view of this many
// points is, at this display scale. (Lesson 005)
func pixels(points: CGFloat, scale: CGFloat) -> Int {
    Int(points * scale)
}

// 7. And back: return the width in points of an image this many pixels wide.
// (Lesson 005)
func points(pixels: Int, scale: CGFloat) -> CGFloat {
    CGFloat(pixels) / scale
}

// 8. Convert UIKit's size class to SwiftUI's, or nil for .unspecified.
// (Lesson 005)
func swiftUISizeClass(_ sizeClass: UIUserInterfaceSizeClass) -> UserInterfaceSizeClass? {
    UserInterfaceSizeClass(sizeClass)
}

// 9. An iPhone held upright is compact wide and regular tall. Return true
// for exactly that pair. (Lesson 005)
func isUprightPhone(horizontal: UserInterfaceSizeClass?, vertical: UserInterfaceSizeClass?) -> Bool {
    horizontal == .compact && vertical == .regular
}

// 10. Make a UITraitCollection with dark mode and the given display scale.
// (Lessons 005 and 007)
func darkTraits(scale: CGFloat) -> UITraitCollection {
    UITraitCollection { traits in
        traits.userInterfaceStyle = .dark
        traits.displayScale = scale
    }
}

// 11. Return the part of the screen inside the safe area, as a rectangle.
// (Lesson 006)
func safeRect(screen: CGSize, insets: UIEdgeInsets) -> CGRect {
    CGRect(origin: .zero, size: screen).inset(by: insets)
}

// 12. Does a view with this frame sit fully inside the safe area?
// (Lesson 006)
func isFullyVisible(_ frame: CGRect, screen: CGSize, insets: UIEdgeInsets) -> Bool {
    safeRect(screen: screen, insets: insets).contains(frame)
}

// 13. Return UIColor.label as it looks in dark mode: resolve it for dark
// traits. (Lesson 007)
func labelInDark() -> UIColor {
    UIColor.label.resolvedColor(with: UITraitCollection(userInterfaceStyle: .dark))
}

// 14. Make a dynamic UIColor that is `light` in light mode and `dark` in dark
// mode. (Lesson 007)
func dynamicColor(light: UIColor, dark: UIColor) -> UIColor {
    UIColor { traits in
        traits.userInterfaceStyle == .dark ? dark : light
    }
}

// 15. Convert UIKit's interface style to SwiftUI's ColorScheme, or nil when
// it is .unspecified. (Lesson 007)
func colorScheme(for style: UIUserInterfaceStyle) -> ColorScheme? {
    switch style {
    case .light: .light
    case .dark: .dark
    default: nil
    }
}

// 16. Return Color.primary resolved in an environment with the given color
// scheme. (Lesson 007)
func resolvedPrimary(in scheme: ColorScheme) -> Color.Resolved {
    var environment = EnvironmentValues()
    environment.colorScheme = scheme
    return Color.primary.resolve(in: environment)
}
