// 119: Saving Codable values to a file
//
// For a small app, saving your model as JSON is often all the persistence
// you need. Make the types Codable, encode the array to Data with
// JSONEncoder, and write the Data to a file; at launch, read and decode it.
// The JSON is shown below the list, so you can see exactly what is stored.
//
// Run: ./run 119

import SwiftUI

struct TodoItem: Codable, Identifiable {
    var id = UUID()
    var title: String
    var done = false
    var due: Date?
}

// A tiny store: load once, save after every change.
@MainActor
@Observable
final class TaskStore {
    var tasks: [TodoItem] = [] {
        didSet { save() }
    }
    private(set) var json = ""
    let url = URL.documentsDirectory.appending(path: "lesson119-tasks.json")

    init() {
        load()
    }

    func load() {
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601 // must match the encoder
            tasks = try decoder.decode([TodoItem].self, from: data)
            print("loaded \(tasks.count) tasks")
        } catch {
            // No file yet (first launch), or it couldn't be read: start fresh.
            print("starting fresh: \(error.localizedDescription)")
            tasks = [TodoItem(title: "Buy milk"), TodoItem(title: "Call Sam", done: true)]
        }
    }

    func save() {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        encoder.dateEncodingStrategy = .iso8601 // readable dates, not seconds
        do {
            let data = try encoder.encode(tasks)
            try data.write(to: url, options: .atomic)
            json = String(decoding: data, as: UTF8.self)
        } catch {
            print("save failed: \(error)")
        }
    }
}

public struct Lesson: View {
    public init() {}

    @State private var store = TaskStore()

    public var body: some View {
        NavigationStack {
            List {
                Section("Tasks") {
                    // $store.tasks gives a binding to each element.
                    ForEach($store.tasks) { $task in
                        Toggle(task.title, isOn: $task.done)
                    }
                    .onDelete { store.tasks.remove(atOffsets: $0) }
                }
                Section("The file") {
                    Text(store.json)
                        .font(.caption.monospaced())
                }
            }
            .navigationTitle("Codable file")
            .toolbar {
                Button("Add", systemImage: "plus") {
                    store.tasks.append(TodoItem(title: "Item \(store.tasks.count + 1)", due: .now))
                }
            }
        }
    }
}

// Decoding is strict: if you add a property later, old files lack that key
// and decoding fails. Give new properties an optional type, or write a
// custom init(from:), so old files still load.

#Preview {
    Lesson()
}

// TRY IT: run the lesson, add a task, then run it again. Is the task still
// there? Now rename `title` to `name` in the struct and run once more.
