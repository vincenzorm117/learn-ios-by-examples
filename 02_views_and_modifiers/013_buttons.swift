// 013: Buttons
//
// A Button has an action, the code to run when tapped, and a label, the view
// to show. The label can be a simple title or any view you like. A button
// style decides how it looks, and a role tells the system what it means, such
// as .destructive for deleting. Tap the buttons and watch the terminal.
//
// Run: ./run 13

import SwiftUI

public struct Lesson: View {
    public init() {}

    // A count this screen owns (lesson 041 explains @State).
    @State private var taps = 0

    public var body: some View {
        VStack(spacing: 18) {
            Text("Taps: \(taps)")
                .font(.largeTitle.bold())
                .monospacedDigit()

            // The short form: a title and an action.
            Button("Add one") {
                taps += 1
                print("tapped, taps = \(taps)")
            }

            // The long form: any view as the label.
            Button {
                taps += 10
                print("added ten, taps = \(taps)")
            } label: {
                VStack {
                    Image(systemName: "plus.circle.fill").font(.largeTitle)
                    Text("Add ten")
                }
            }

            // Styles.
            HStack {
                Button("Bordered") { taps += 1 }
                    .buttonStyle(.bordered)
                Button("Prominent") { taps += 1 }
                    .buttonStyle(.borderedProminent)
                Button("Glass") { taps += 1 }
                    .buttonStyle(.glass)
            }

            // A role: destructive buttons are red, and alerts and menus treat them specially.
            Button("Reset", role: .destructive) {
                taps = 0
                print("reset")
            }
            .buttonStyle(.bordered)

            // Sizes, and a disabled button.
            HStack {
                Button("Small") {}.controlSize(.small)
                Button("Large") {}.controlSize(.large)
                Button("Disabled") {}.disabled(true)
            }
            .buttonStyle(.bordered)
        }
        .padding()
    }
}

// In UIKit a UIButton calls an action you attach with addAction, and
// UIButton.Configuration plays the role of a button style (lesson 136).

// TRY IT: add a "Subtract one" button that is disabled when taps is 0.
