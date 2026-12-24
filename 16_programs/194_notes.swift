// 194: Program: notes
//
// A notes app with SwiftData (lessons 120 to 125): a list of notes, newest
// first, with pinned notes on top; search through titles and text; swipe to
// delete or pin; and an editor that saves as you type. The store is a file
// of its own in the app's Application Support folder, so it doesn't mix with
// other lessons' data. A few sample notes are added the first time.
//
// Run: ./run 194

import SwiftData
import SwiftUI

@Model
final class Note {
    var title: String
    var body: String
    var created: Date
    var modified: Date
    var isPinned: Bool

    init(title: String, body: String = "", isPinned: Bool = false, created: Date = .now) {
        self.title = title
        self.body = body
        self.created = created
        self.modified = created
        self.isPinned = isPinned
    }
}

public struct Lesson: View {
    public init() {}

    // One container for the lesson, stored in its own file.
    @State private var container: ModelContainer = {
        // Application Support may not exist yet on a fresh device.
        try? FileManager.default.createDirectory(at: .applicationSupportDirectory,
                                                 withIntermediateDirectories: true)
        let url = URL.applicationSupportDirectory.appending(path: "194_notes.store")
        let configuration = ModelConfiguration(url: url)
        do {
            return try ModelContainer(for: Note.self, configurations: configuration)
        } catch {
            fatalError("could not open the notes store: \(error)")
        }
    }()

    public var body: some View {
        NotesScreen()
            .modelContainer(container)
    }
}

struct NotesScreen: View {
    @Environment(\.modelContext) private var context
    @State private var searchText = ""
    @State private var path: [Note] = []

    var body: some View {
        NavigationStack(path: $path) {
            // The list is a separate view, so its @Query can depend on the
            // search text, given to its initializer.
            NoteList(searchText: searchText)
                .navigationTitle("Notes")
                .searchable(text: $searchText, prompt: "Search notes")
                .navigationDestination(for: Note.self) { note in
                    NoteEditor(note: note)
                }
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("New Note", systemImage: "square.and.pencil") {
                            let note = Note(title: "")
                            context.insert(note)
                            path.append(note)
                        }
                    }
                }
        }
        .onAppear(perform: addSamplesIfEmpty)
    }

    func addSamplesIfEmpty() {
        let count = (try? context.fetchCount(FetchDescriptor<Note>())) ?? 0
        print("notes in the store: \(count)")
        guard count == 0 else { return }
        let day: TimeInterval = 86_400
        context.insert(Note(title: "Welcome", body: "Swipe a note left to delete it, or right to pin it. Tap + to write a new one.", isPinned: true))
        context.insert(Note(title: "Shopping", body: "Oat milk\nCoffee beans\nLemons\nBasil", created: .now - day))
        context.insert(Note(title: "Ideas for the app", body: "Tags, a widget, and sharing a note as text with ShareLink.", created: .now - 3 * day))
        context.insert(Note(title: "Book list", body: "The Swift Programming Language\nDesign of Everyday Things", created: .now - 9 * day))
        print("added 4 sample notes")
    }
}

struct NoteList: View {
    @Environment(\.modelContext) private var context
    @Query private var notes: [Note]
    private let searchText: String

    init(searchText: String) {
        self.searchText = searchText
        // An empty search matches everything. localizedStandardContains
        // ignores case and accents, like the system's own search.
        let predicate = #Predicate<Note> { note in
            searchText.isEmpty
                || note.title.localizedStandardContains(searchText)
                || note.body.localizedStandardContains(searchText)
        }
        _notes = Query(filter: predicate, sort: [
            SortDescriptor(\Note.modified, order: .reverse),
        ])
    }

    // Pinned notes first; @Query can't sort by a Bool, so do it here.
    private var pinned: [Note] { notes.filter(\.isPinned) }
    private var others: [Note] { notes.filter { !$0.isPinned } }

    var body: some View {
        List {
            if !pinned.isEmpty {
                Section("Pinned") { rows(pinned) }
            }
            Section(pinned.isEmpty ? "" : "Notes") { rows(others) }
        }
        .overlay {
            if notes.isEmpty {
                if searchText.isEmpty {
                    ContentUnavailableView("No Notes", systemImage: "note.text", description: Text("Tap the pencil to write one."))
                } else {
                    ContentUnavailableView.search(text: searchText)
                }
            }
        }
    }

    func rows(_ notes: [Note]) -> some View {
        ForEach(notes) { note in
            NavigationLink(value: note) {
                NoteRow(note: note)
            }
            .swipeActions(edge: .trailing) {
                Button("Delete", systemImage: "trash", role: .destructive) {
                    context.delete(note)
                }
            }
            .swipeActions(edge: .leading) {
                Button(note.isPinned ? "Unpin" : "Pin", systemImage: note.isPinned ? "pin.slash" : "pin") {
                    note.isPinned.toggle()
                }
                .tint(.orange)
            }
        }
    }
}

struct NoteRow: View {
    let note: Note

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(note.title.isEmpty ? "New Note" : note.title)
                .font(.headline)
                .lineLimit(1)
            HStack(alignment: .firstTextBaseline) {
                Text(note.modified, format: .relative(presentation: .named))
                    .foregroundStyle(.secondary)
                Text(note.body.replacingOccurrences(of: "\n", with: " "))
                    .foregroundStyle(.tertiary)
                    .lineLimit(1)
            }
            .font(.subheadline)
        }
    }
}

struct NoteEditor: View {
    @Environment(\.modelContext) private var context
    @Bindable var note: Note
    @FocusState private var focus: Field?

    enum Field { case title, body }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            TextField("Title", text: $note.title)
                .font(.title.bold())
                .focused($focus, equals: .title)
                .submitLabel(.next)
                .onSubmit { focus = .body }
                .padding(.horizontal)
            Text("Edited \(note.modified.formatted(date: .abbreviated, time: .shortened))")
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(.horizontal)
            TextEditor(text: $note.body)
                .focused($focus, equals: .body)
                .padding(.horizontal, 12)
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                ShareLink(item: "\(note.title)\n\n\(note.body)")
            }
        }
        // Every change updates the modified date. SwiftData saves by itself.
        .onChange(of: note.title) { note.modified = .now }
        .onChange(of: note.body) { note.modified = .now }
        .onAppear { if note.title.isEmpty { focus = .title } }
        .onDisappear {
            // Don't keep notes that were opened and left empty.
            if note.title.isEmpty && note.body.isEmpty {
                context.delete(note)
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a word count under the editor, and a second sort order
// (by title) chosen from a toolbar menu.
