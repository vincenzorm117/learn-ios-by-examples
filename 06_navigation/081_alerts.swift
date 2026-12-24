// 081: Alerts
//
// An alert interrupts with a short message and one to three buttons. Like a
// sheet, it is driven by state: .alert(title, isPresented:) shows it while a
// Bool is true, and any button closes it. A button with role .destructive is
// shown in red, and .cancel marks the safe choice. The presenting: form
// passes a value to the buttons and message, such as an error.
//
// Run: ./run 81

import SwiftUI

struct SaveError: Error {
    let reason: String
}

public struct Lesson: View {
    public init() {}

    @State private var showingDelete = false
    @State private var items = ["Photo 1", "Photo 2", "Photo 3"]
    @State private var showingError = false
    @State private var lastError: SaveError?

    public var body: some View {
        NavigationStack {
            List {
                ForEach(items, id: \.self) { Text($0) }
                Section {
                    Button("Delete all…", role: .destructive) { showingDelete = true }
                        .disabled(items.isEmpty)
                    Button("Save (fails)") {
                        lastError = SaveError(reason: "The disk is full.")
                        showingError = true
                    }
                }
            }
            .navigationTitle("Alerts")
            .alert("Delete all photos?", isPresented: $showingDelete) {
                // The buttons. Tapping any of them closes the alert.
                Button("Delete", role: .destructive) { items.removeAll() }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("This can't be undone.")
            }
            // The value given to presenting: is handed to both closures.
            .alert("Couldn't save", isPresented: $showingError, presenting: lastError) { _ in
                Button("OK") {}
            } message: { error in
                Text(error.reason)
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a TextField to the first alert's buttons (alerts can hold one)
// that asks the user to type DELETE before the Delete button does anything.
