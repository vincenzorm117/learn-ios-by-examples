// 118: Files in the Documents folder
//
// Each app has its own container, with a few standard folders. Documents is
// for the user's own work: it is backed up, and can be shown in the Files
// app. URL.documentsDirectory finds it. Writing and reading text is one call
// each, and FileManager lists, checks and deletes files.
//
// Run: ./run 118

import SwiftUI

// Our own subfolder keeps this lesson's files apart from the others'.
let folder = URL.documentsDirectory.appending(path: "Lesson118", directoryHint: .isDirectory)
let noteURL = folder.appending(path: "note.txt")

public struct Lesson: View {
    public init() {}

    @State private var text = ""
    @State private var files: [String] = []
    @State private var status = ""

    public var body: some View {
        Form {
            Section("note.txt") {
                TextEditor(text: $text)
                    .frame(height: 120)
                HStack {
                    Button("Save") { save() }
                    Spacer()
                    Button("Load") { load() }
                    Spacer()
                    Button("Delete", role: .destructive) { delete() }
                }
                .buttonStyle(.borderless) // separate tap areas in one Form row
            }
            Section("Files in Documents/Lesson118") {
                if files.isEmpty { Text("none").foregroundStyle(.secondary) }
                ForEach(files, id: \.self) { Text($0) }
            }
            Section("Status") {
                Text(status).font(.footnote)
            }
        }
        .onAppear {
            print("Documents: \(URL.documentsDirectory.path())")
            load()
        }
    }

    func save() {
        do {
            // Create the folder if needed (no error if it already exists).
            try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
            // atomically: write to a temporary file, then swap it in, so a
            // crash halfway never leaves half a file.
            try text.write(to: noteURL, atomically: true, encoding: .utf8)
            status = "Saved \(text.utf8.count) bytes."
        } catch {
            status = "Save failed: \(error.localizedDescription)"
        }
        refreshList()
    }

    func load() {
        // fileExists answers before we try, so a missing file isn't an error.
        guard FileManager.default.fileExists(atPath: noteURL.path()) else {
            text = "Write something here, then tap Save."
            status = "No note.txt yet."
            refreshList()
            return
        }
        do {
            text = try String(contentsOf: noteURL, encoding: .utf8)
            status = "Loaded from \(noteURL.lastPathComponent)."
        } catch {
            status = "Load failed: \(error.localizedDescription)"
        }
        refreshList()
    }

    func delete() {
        try? FileManager.default.removeItem(at: noteURL)
        status = "Deleted."
        refreshList()
    }

    func refreshList() {
        files = (try? FileManager.default.contentsOfDirectory(atPath: folder.path())) ?? []
        print("files: \(files)")
    }
}

// The other folders: Library/Application Support for app data the user
// doesn't see (SwiftData keeps its store there), Library/Caches for things
// you can download again (lesson 127), and tmp for scratch files.

#Preview {
    Lesson()
}

// TRY IT: show each file's size next to its name. FileManager's
// attributesOfItem(atPath:) returns it under the .size key.
