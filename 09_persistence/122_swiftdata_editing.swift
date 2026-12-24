// 122: Editing: insert, change, delete, and autosave
//
// A model object is a reference you can change directly: set a property and
// SwiftData notices. @Bindable (lesson 044) gives you bindings to a model's
// properties for TextFields and Toggles. context.delete removes an object.
// The main context autosaves soon after changes; call save() yourself when
// you need the data on disk right now, such as before the app may be closed.
//
// Run: ./run 122

import SwiftData
import SwiftUI

@Model
final class Note {
    var title: String
    var text: String
    var pinned: Bool
    var created: Date

    init(title: String, text: String = "", pinned: Bool = false) {
        self.title = title
        self.text = text
        self.pinned = pinned
        self.created = .now
    }
}

let container: ModelContainer = {
    try? FileManager.default.createDirectory(at: .applicationSupportDirectory,
                                             withIntermediateDirectories: true)
    let url = URL.applicationSupportDirectory.appending(path: "lesson122.store")
    return try! ModelContainer(for: Note.self, configurations: ModelConfiguration(url: url))
}()

public struct Lesson: View {
    public init() {}

    public var body: some View {
        NotesList().modelContainer(container)
    }
}

struct NotesList: View {
    @Query(sort: \Note.created) private var notes: [Note]
    @Environment(\.modelContext) private var context

    var body: some View {
        NavigationStack {
            List {
                ForEach(notes) { note in
                    NavigationLink {
                        NoteEditor(note: note)
                    } label: {
                        Label(note.title, systemImage: note.pinned ? "pin.fill" : "note.text")
                    }
                }
                // Swipe to delete, or use Edit.
                .onDelete { offsets in
                    for index in offsets {
                        context.delete(notes[index])
                    }
                }
                Section {
                    // hasChanges is true until the next save, by you or autosave.
                    LabeledContent("Unsaved changes", value: context.hasChanges ? "yes" : "no")
                    LabeledContent("Autosave", value: context.autosaveEnabled ? "on" : "off")
                    Button("Save now") {
                        do {
                            try context.save()
                            print("saved \(notes.count) notes")
                        } catch {
                            print("save failed: \(error)")
                        }
                    }
                }
            }
            .navigationTitle("Notes")
            .toolbar {
                EditButton()
                Button("New", systemImage: "square.and.pencil") {
                    context.insert(Note(title: "Note \(notes.count + 1)"))
                }
            }
        }
        .onAppear {
            if notes.isEmpty {
                context.insert(Note(title: "Shopping", text: "Eggs, bread", pinned: true))
                context.insert(Note(title: "Ideas", text: "A bird-watching app"))
            }
            print("notes at launch: \(notes.count), autosave: \(context.autosaveEnabled)")
        }
    }
}

struct NoteEditor: View {
    // @Bindable turns the model's properties into bindings: $note.title.
    @Bindable var note: Note

    var body: some View {
        Form {
            TextField("Title", text: $note.title)
            Toggle("Pinned", isOn: $note.pinned)
            TextEditor(text: $note.text).frame(minHeight: 160)
        }
        .navigationTitle(note.title)
        // No Save button: typing changes the object, and autosave stores it.
    }
}

#Preview {
    Lesson()
}

// TRY IT: set context.autosaveEnabled = false in onAppear, make a change,
// and run the lesson again without tapping Save now. Is the change kept?
