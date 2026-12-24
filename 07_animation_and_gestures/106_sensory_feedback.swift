// 106: Sensory feedback
//
// A small tap from the iPhone's haptic engine tells the user that something
// happened: a success, a selection change, a limit reached. .sensoryFeedback
// plays one when a value changes: .success, .error, .selection, .increase,
// .impact and more. The Simulator has no haptics, so you'll only feel it on a
// real device; the print shows when it would play. Lesson 169 covers UIKit's
// feedback generators.
//
// Run: ./run 106

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var count = 0
    @State private var flavour = "Vanilla"
    @State private var saved = 0

    public var body: some View {
        Form {
            Section("A tap on each step") {
                Stepper("Count: \(count)", value: $count, in: 0...5)
                    // .increase or .decrease depending on the direction,
                    // and a warning at the limits.
                    .sensoryFeedback(trigger: count) { old, new in
                        print("feedback: count \(old) -> \(new)")
                        if new == 5 || new == 0 { return .warning }
                        return new > old ? .increase : .decrease
                    }
            }
            Section("A tick on each change of selection") {
                Picker("Flavour", selection: $flavour) {
                    ForEach(["Vanilla", "Chocolate", "Strawberry"], id: \.self) { Text($0) }
                }
                .pickerStyle(.segmented)
                .sensoryFeedback(.selection, trigger: flavour)
            }
            Section("Success when saved") {
                Button("Save") { saved += 1 }
                    .sensoryFeedback(.success, trigger: saved)
                Text("Saved \(saved) times")
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: give the Save button .sensoryFeedback(.impact(weight: .heavy,
// intensity: 1), trigger: saved) instead, and feel the difference on a device.
