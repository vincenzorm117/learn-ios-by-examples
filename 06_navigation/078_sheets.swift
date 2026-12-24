// 078: Sheets
//
// A sheet slides a screen up over the current one, for a task that stands on
// its own: composing a message, adding an item. .sheet(isPresented:) shows it
// while a Bool is true. .sheet(item:) shows it while an optional holds a
// value, and hands that value to the sheet. Inside the sheet,
// @Environment(\.dismiss) closes it. The user can also swipe it down.
//
// Run: ./run 78

import SwiftUI

struct Note: Identifiable {
    let id = UUID()
    let text: String
}

public struct Lesson: View {
    public init() {}

    @State private var showingNew = false
    @State private var notes = [Note(text: "Buy milk"), Note(text: "Call Sam")]
    @State private var selected: Note?   // non-nil while its sheet is up

    public var body: some View {
        NavigationStack {
            List {
                Section("Tap a note to open it in a sheet") {
                    ForEach(notes) { note in
                        Button(note.text) { selected = note }
                    }
                }
            }
            .navigationTitle("Notes")
            .toolbar {
                Button("New", systemImage: "plus") { showingNew = true }
            }
            // Shown while showingNew is true. Dismissing sets it back to false.
            .sheet(isPresented: $showingNew) {
                NewNoteSheet { text in
                    notes.append(Note(text: text))
                }
            }
            // Shown while selected is non-nil; the closure gets the value.
            .sheet(item: $selected) { note in
                Text(note.text)
                    .font(.largeTitle)
                    .padding()
            }
        }
    }
}

struct NewNoteSheet: View {
    let onSave: (String) -> Void
    @State private var text = ""
    // dismiss closes whatever presented this view: a sheet here.
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        // A NavigationStack of its own gives the sheet a title and toolbar.
        NavigationStack {
            Form {
                TextField("Note", text: $text)
            }
            .navigationTitle("New Note")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        onSave(text)
                        dismiss()
                    }
                    .disabled(text.isEmpty)
                }
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add .interactiveDismissDisabled(!text.isEmpty) to the Form, so the
// sheet can't be swiped away while there is unsaved text.
