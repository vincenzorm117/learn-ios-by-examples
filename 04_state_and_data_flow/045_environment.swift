// 045: Environment values: settings that flow down
//
// The environment is a set of values that SwiftUI passes down the view tree:
// the color scheme, the text size, the locale, and many more. Any view can
// read one with `@Environment(\.name)`, however deep it is. A parent can
// change a value for everything inside it with `.environment(\.name, value)`.
// You don't pass these by hand, so views in between don't need to know.
//
// Run: ./run 45

import SwiftUI

// A view deep in the tree reads what it needs.
struct SettingsReport: View {
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dynamicTypeSize) private var typeSize
    @Environment(\.locale) private var locale
    @Environment(\.isEnabled) private var isEnabled

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Color scheme: \(colorScheme == .dark ? "dark" : "light")")
            Text("Type size: \(String(describing: typeSize))")
            Text("Locale: \(locale.identifier)")
            Text("Enabled: \(isEnabled ? "yes" : "no")")
            // Dates and numbers format for the locale in the environment.
            Text(Date.now, format: .dateTime.day().month(.wide).year())
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.background.secondary, in: .rect(cornerRadius: 12))
    }
}

public struct Lesson: View {
    // The environment is read-only from here; only a parent can change it.
    @Environment(\.colorScheme) private var colorScheme

    public init() {}

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("As the app sees it").font(.headline)
                SettingsReport()

                Text("Changed for this part of the tree").font(.headline)
                SettingsReport()
                    .environment(\.colorScheme, .dark)
                    .environment(\.locale, Locale(identifier: "fr_FR"))
                    .environment(\.dynamicTypeSize, .xLarge)

                Text("Disabled by a parent").font(.headline)
                // .disabled(true) is a modifier that sets \.isEnabled for you.
                // Many modifiers, such as .font, work through the environment.
                SettingsReport()
                    .disabled(true)

                // colorScheme = .dark // ERROR: cannot assign to property: 'colorScheme' is a get-only property
            }
            .padding()
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: switch the Simulator to dark mode (Settings > Developer > Dark
// Appearance, or Shift-Command-A) and watch the first report change.
