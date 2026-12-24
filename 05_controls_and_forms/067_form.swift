// 067: Form
//
// A Form arranges controls the way the Settings app does: grouped rows,
// with each control drawn to suit a list. Section gives a group a header and
// a footer. LabeledContent shows a label with a value on the right. You write
// the same Toggle, Picker and TextField as before; the Form changes how they
// look. It scrolls by itself. UIKit would need a grouped UITableView.
//
// Run: ./run 67

import SwiftUI

public struct Lesson: View {
    @State private var name = "Ada Lovelace"
    @State private var notifications = true
    @State private var sounds = true
    @State private var frequency = "Daily"
    @State private var fontSize = 17.0

    public init() {}

    public var body: some View {
        NavigationStack {
            Form {
                Section("Profile") {
                    TextField("Name", text: $name)
                    LabeledContent("Plan", value: "Free")
                    LabeledContent("Storage") {
                        Text(1_250_000_000, format: .byteCount(style: .file))
                    }
                }

                Section {
                    Toggle("Notifications", isOn: $notifications)
                    // Depends on the toggle above: disabled while it is off.
                    Toggle("Sounds", isOn: $sounds)
                        .disabled(!notifications)
                    Picker("Summary", selection: $frequency) {
                        ForEach(["Never", "Daily", "Weekly"], id: \.self) { Text($0) }
                    }
                } header: {
                    Text("Notifications")
                } footer: {
                    Text("Sounds play only while notifications are on.")
                }

                Section("Reading") {
                    // A row can hold any views.
                    VStack(alignment: .leading) {
                        Text("Text size: \(Int(fontSize))")
                        Slider(value: $fontSize, in: 12...28, step: 1)
                    }
                    Text("The quick brown fox")
                        .font(.system(size: fontSize))
                }

                Section {
                    Button("Sign out", role: .destructive) { print("signed out \(name)") }
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a "Quiet hours" section with a DatePicker for the start time
// (lesson 065) and a footer that explains it.
