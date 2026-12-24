// 178: Traits and custom actions
//
// Traits tell VoiceOver what kind of thing an element is: a button, a
// header, selected, and so on. SwiftUI sets them for its own controls, but a
// view with onTapGesture is not a button until you say so. Custom actions put
// extra commands (the ones you'd find in a swipe or a menu) in VoiceOver's
// rotor, and an adjustable action lets the user swipe up and down to change
// a value.
//
// Run: ./run 178

import SwiftUI

struct Message: Identifiable {
    let id: Int
    let sender: String
    let text: String
    var isRead = false
}

public struct Lesson: View {
    public init() {}

    @State private var messages = [
        Message(id: 1, sender: "Ana", text: "Lunch at noon?"),
        Message(id: 2, sender: "Ben", text: "The build is green again."),
        Message(id: 3, sender: "Chloe", text: "Slides attached."),
    ]
    @State private var volume = 5
    @State private var log = "No actions yet"

    public var body: some View {
        List {
            Section {
                ForEach($messages) { $message in
                    HStack {
                        Circle().fill(message.isRead ? .clear : .blue).frame(width: 10)
                        VStack(alignment: .leading) {
                            Text(message.sender).bold()
                            Text(message.text).foregroundStyle(.secondary)
                        }
                    }
                    .onTapGesture { message.isRead.toggle() }
                    // One element per row, which acts as a button.
                    .accessibilityElement(children: .combine)
                    .accessibilityAddTraits(.isButton)
                    .accessibilityValue(message.isRead ? "read" : "unread")
                    // In the rotor: swipe up or down to pick, double-tap to run.
                    .accessibilityAction(named: "Delete") {
                        messages.removeAll { $0.id == message.id }
                        log = "Deleted a message from \(message.sender)"
                    }
                    .accessibilityAction(named: message.isRead ? "Mark as Unread" : "Mark as Read") {
                        message.isRead.toggle()
                        log = "Toggled \(message.sender)"
                    }
                }
            } header: {
                Text("Inbox")
                    // Headers let VoiceOver users jump from section to section.
                    .accessibilityAddTraits(.isHeader)
            }

            Section("Adjustable") {
                HStack {
                    Image(systemName: "speaker.wave.2")
                    ProgressView(value: Double(volume), total: 10)
                    Stepper("", value: $volume, in: 0...10).labelsHidden()
                }
                // Read as one control that responds to swipe up and down.
                .accessibilityElement()
                .accessibilityLabel("Volume")
                .accessibilityValue("\(volume) of 10")
                .accessibilityAdjustableAction { direction in
                    switch direction {
                    case .increment: volume = min(volume + 1, 10)
                    case .decrement: volume = max(volume - 1, 0)
                    @unknown default: break
                    }
                }
            }

            Section("Last action") { Text(log) }
        }
        .onChange(of: log) { print(log) }
    }
}

// TRY IT: in Accessibility Inspector, pick a message row and run its custom
// actions from the Actions list.
