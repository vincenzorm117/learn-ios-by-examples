// 082: Confirmation dialogs
//
// A confirmation dialog offers a choice between actions, often to confirm
// something the user just started. On iPhone it rises from the bottom of
// the screen (or near the button that opened it), and it can hold more
// buttons than an alert. Its form is the same as .alert's. The title is only
// shown if you ask for it with titleVisibility.
//
// Run: ./run 82

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var showingOptions = false
    @State private var status = "Draft"

    public var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "doc.text")
                .font(.system(size: 80))
                .foregroundStyle(.tint)
            Text("Status: \(status)")
                .font(.title2)
            Button("Change status…") { showingOptions = true }
                .buttonStyle(.borderedProminent)
                .confirmationDialog("Change the status", isPresented: $showingOptions,
                                    titleVisibility: .visible) {
                    Button("Publish") { status = "Published" }
                    Button("Save as draft") { status = "Draft" }
                    Button("Archive") { status = "Archived" }
                    Button("Delete", role: .destructive) { status = "Deleted" }
                    // A Cancel button is added for you if you leave it out.
                } message: {
                    Text("Published documents can be seen by everyone.")
                }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: show the dialog from a toolbar button instead. Where does it appear?
