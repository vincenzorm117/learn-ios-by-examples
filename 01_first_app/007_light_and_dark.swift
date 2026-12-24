// 007: Light and dark
//
// Every iOS app should look right in light and dark mode. The easy way is
// semantic colors: .primary, .secondary and the system backgrounds mean
// "the right color for text" or "for a background" and change with the mode.
// A fixed color such as .black stays black. A view can read the mode from
// `colorScheme`, and .preferredColorScheme() asks the window for one.
//
// Run: ./run 7

import SwiftUI

public struct Lesson: View {
    public init() {}

    // Forcing dark is something this screen owns, so it is @State (lesson 041).
    @State private var forceDark = false

    public var body: some View {
        VStack(spacing: 20) {
            HStack(spacing: 12) {
                Sample()
                // .environment overrides the mode for this one view, to compare.
                Sample()
                    .environment(\.colorScheme, .dark)
            }
            Toggle("Force dark (preferredColorScheme)", isOn: $forceDark)
                .padding(.horizontal)
        }
        .padding()
        // nil means "follow the system setting".
        .preferredColorScheme(forceDark ? .dark : nil)
    }
}

struct Sample: View {
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(colorScheme == .dark ? "dark" : "light")
                .font(.title2.bold())
            Text("primary").foregroundStyle(.primary)
            Text("secondary").foregroundStyle(.secondary)
            // Fixed: unreadable on a dark background.
            Text("fixed black").foregroundStyle(.black)
            // UIKit's semantic colors work in SwiftUI too.
            Text("systemBlue").foregroundStyle(Color(uiColor: .systemBlue))
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .secondarySystemBackground), in: .rect(cornerRadius: 12))
        .onAppear {
            print("Sample appeared in", colorScheme == .dark ? "dark" : "light", "mode")
        }
    }
}

// In UIKit the mode is traitCollection.userInterfaceStyle, and colors such as
// UIColor.label and .systemBackground resolve themselves the same way.

// TRY IT: switch the whole Simulator to dark mode with
// `xcrun simctl ui Lessons-J appearance dark` (or your simulator's name), and
// back with `light`.
