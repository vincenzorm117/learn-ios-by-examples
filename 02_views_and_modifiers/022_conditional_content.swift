// 022: Conditional content
//
// An if/else in a body makes two different views, one for each branch. When
// the condition flips, SwiftUI removes one and inserts the other: the new one
// starts fresh, and any state inside the old one is lost. Changing a modifier's
// value instead, with a ternary such as `big ? 40 : 20`, keeps the same view.
// Tap the counters, then flip the switch, and watch the terminal.
//
// Run: ./run 22

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var big = false

    public var body: some View {
        VStack(spacing: 24) {
            Toggle("Big", isOn: $big)

            // Two branches: two separate Counters. Flipping resets the count.
            GroupBox("if / else") {
                if big {
                    Counter(name: "if branch").font(.largeTitle)
                } else {
                    Counter(name: "else branch").font(.body)
                }
            }

            // One Counter whose font changes. Flipping keeps the count.
            GroupBox("ternary in a modifier") {
                Counter(name: "ternary").font(big ? .largeTitle : .body)
            }
        }
        .padding()
    }
}

struct Counter: View {
    let name: String
    @State private var count = 0

    var body: some View {
        Button("\(name): \(count)") {
            count += 1
        }
        .frame(maxWidth: .infinity)
        // These show when SwiftUI inserts and removes the view.
        .onAppear { print("\(name) appeared") }
        .onDisappear { print("\(name) disappeared") }
    }
}

// Behind the scenes the if/else becomes _ConditionalContent<A, B>: a view that
// holds one branch or the other. The branch is part of each view's identity
// (lesson 050), so the two Counters are different views to SwiftUI.

// TRY IT: change the if/else to use the same name for both branches. Does the
// count survive a flip now? Why not?
