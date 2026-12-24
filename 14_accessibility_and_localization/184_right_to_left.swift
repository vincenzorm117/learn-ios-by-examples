// 184: Right-to-left layout
//
// Arabic and Hebrew read from right to left, and so does the whole screen:
// the back button moves to the right, and stacks run the other way. SwiftUI
// does this for you as long as you say leading and trailing, never left and
// right. Symbols with a direction, like arrow.forward, flip by themselves; your own
// images flip with flipsForRightToLeftLayoutDirection(true). The toggle
// sets layoutDirection in the environment. For a whole app, run it with
// `-AppleLanguages (ar)`, or the scheme's "Right-to-Left Pseudolanguage".
//
// Run: ./run 184

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var rightToLeft = true

    public var body: some View {
        NavigationStack {
            List {
                Section("Leading and trailing") {
                    HStack {
                        Image(systemName: "person.circle.fill").font(.largeTitle)
                        VStack(alignment: .leading) {
                            Text("Leading is the start")
                            Text("of the line").foregroundStyle(.secondary)
                        }
                        Spacer()
                        Image(systemName: "chevron.forward") // flips by itself
                    }
                    Text("Padded on the leading side")
                        .padding(.leading, 40)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }

                Section("Images") {
                    HStack(spacing: 30) {
                        arrow("arrow.right", "never flips")
                        arrow("arrow.forward", "flips by itself")
                        arrow("arrow.right", "flips when asked", flips: true)
                    }
                    .frame(maxWidth: .infinity)
                }

                Section("Fixed direction") {
                    // Some things should not flip: a media scrubber or a
                    // phone number. Force their direction back.
                    Text("+44 20 7946 0000")
                        .environment(\.layoutDirection, .leftToRight)
                }

                Section {
                    Toggle("Right to left", isOn: $rightToLeft)
                }
            }
            .navigationTitle("Layout direction")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) { Button("Back", systemImage: "chevron.backward") {} }
            }
        }
        // Everything inside follows this direction.
        .environment(\.layoutDirection, rightToLeft ? .rightToLeft : .leftToRight)
        .onChange(of: rightToLeft, initial: true) {
            print("layout direction: \(rightToLeft ? "right to left" : "left to right")")
        }
    }

    // "arrow.right" always points right, like your own images; "arrow.forward"
    // points the way the text runs.
    func arrow(_ name: String, _ caption: String, flips: Bool = false) -> some View {
        VStack(spacing: 6) {
            Image(systemName: name)
                .font(.title)
                .flipsForRightToLeftLayoutDirection(flips)
            Text(caption).font(.caption2).foregroundStyle(.secondary)
        }
    }
}

// In UIKit, use leadingAnchor and trailingAnchor, never leftAnchor, and
// read view.effectiveUserInterfaceLayoutDirection when you must know.

// TRY IT: change .padding(.leading, 40) to .padding(.trailing, 40) and turn
// the toggle on and off.
