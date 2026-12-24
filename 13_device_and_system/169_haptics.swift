// 169: Haptics
//
// UIKit's feedback generators make the iPhone tap your finger: an impact (a
// thud, light to heavy), a notification (success, warning, error) and a
// selection tick. SwiftUI's sensoryFeedback modifier (lesson 106) plays the
// same feedback when a value changes. The Simulator plays nothing, so this
// lesson prints each one; try it on a device to feel the difference.
//
// Run: ./run 169

import SwiftUI
import UIKit

public struct Lesson: View {
    public init() {}

    @State private var taps = 0
    @State private var level = 3.0

    public var body: some View {
        Form {
            Section("UIImpactFeedbackGenerator") {
                ForEach(["light", "medium", "heavy", "soft", "rigid"], id: \.self) { name in
                    Button("Impact: \(name)") {
                        let style: UIImpactFeedbackGenerator.FeedbackStyle = switch name {
                        case "light": .light
                        case "medium": .medium
                        case "heavy": .heavy
                        case "soft": .soft
                        default: .rigid
                        }
                        let generator = UIImpactFeedbackGenerator(style: style)
                        // prepare() wakes the Taptic Engine, so the tap comes
                        // without delay. Call it a moment before, if you can.
                        generator.prepare()
                        generator.impactOccurred()
                        print("impact \(name)")
                    }
                }
            }
            Section("UINotificationFeedbackGenerator") {
                Button("Success") { notify(.success) }
                Button("Warning") { notify(.warning) }
                Button("Error") { notify(.error) }
            }
            Section("sensoryFeedback") {
                // SwiftUI plays the feedback whenever the trigger value changes.
                Button("Tapped \(taps) times") { taps += 1 }
                    .sensoryFeedback(.increase, trigger: taps)
                Slider(value: $level, in: 0...10, step: 1)
                    .sensoryFeedback(.selection, trigger: level)
            }
        }
        .onChange(of: taps) { print("sensoryFeedback .increase, taps = \(taps)") }
        .onChange(of: level) { print("sensoryFeedback .selection, level = \(Int(level))") }
    }

    func notify(_ type: UINotificationFeedbackGenerator.FeedbackType) {
        UINotificationFeedbackGenerator().notificationOccurred(type)
        print("notification \(type.rawValue)")
    }
}

// Haptics add meaning, they don't replace it: a user may turn them off in
// Settings, and an iPad has none. Use them for moments that matter.

// TRY IT: give the impact a strength with impactOccurred(intensity: 0.3).
