// 099: Symbol effects
//
// SF Symbols come with animations of their own. .symbolEffect plays one:
// .bounce or .wiggle when a value changes, .pulse or .variableColor while a
// condition holds, .breathe or .rotate for things in progress. Some symbols
// can also draw on and off. These take one line, and they match what
// Apple's own apps do.
//
// Run: ./run 99

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var bell = 0
    @State private var isSearching = true
    @State private var isMuted = false

    public var body: some View {
        Grid(alignment: .leading, horizontalSpacing: 40, verticalSpacing: 40) {
            GridRow {
                // Plays once each time `bell` changes.
                Image(systemName: "bell.fill")
                    .symbolEffect(.wiggle, value: bell)
                    .onTapGesture { bell += 1 }
                Text("Tap: .wiggle on change")
                    .font(.body)
                    .foregroundStyle(Color.primary)
            }
            GridRow {
                // Repeats while isActive is true.
                Image(systemName: "wifi")
                    .symbolEffect(.variableColor.iterative, isActive: isSearching)
                    .onTapGesture { isSearching.toggle() }
                Text("Tap: .variableColor while active")
                    .font(.body)
                    .foregroundStyle(Color.primary)
            }
            GridRow {
                Image(systemName: "heart.fill")
                    .foregroundStyle(.red)
                    .symbolEffect(.breathe)
                Text(".breathe, always on")
                    .font(.body)
                    .foregroundStyle(Color.primary)
            }
            GridRow {
                Image(systemName: "gear")
                    .symbolEffect(.rotate)
                Text(".rotate, always on")
                    .font(.body)
                    .foregroundStyle(Color.primary)
            }
            GridRow {
                // .replace animates from one symbol to the next.
                Image(systemName: isMuted ? "speaker.slash.fill" : "speaker.wave.3.fill")
                    .contentTransition(.symbolEffect(.replace))
                    .onTapGesture { isMuted.toggle() }
                Text("Tap: .replace between symbols")
                    .font(.body)
                    .foregroundStyle(Color.primary)
            }
        }
        .font(.title)
        .foregroundStyle(.tint)
    }
}

#Preview {
    Lesson()
}

// TRY IT: change .wiggle to .bounce, then to .wiggle.left.
