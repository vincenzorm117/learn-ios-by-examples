// 121: @Query: a live list from the store
//
// @Query fetches models for a view and keeps the result up to date: insert,
// change or delete an object anywhere in the context, and every view that
// queries it redraws. No fetch() calls to remember. Give it a sort order,
// and it hands you a plain array.
//
// Run: ./run 121

import SwiftData
import SwiftUI

@Model
final class Bird {
    var name: String
    var seen: Date

    init(name: String, seen: Date = .now) {
        self.name = name
        self.seen = seen
    }
}

let container: ModelContainer = {
    try? FileManager.default.createDirectory(at: .applicationSupportDirectory,
                                             withIntermediateDirectories: true)
    let url = URL.applicationSupportDirectory.appending(path: "lesson121.store")
    return try! ModelContainer(for: Bird.self, configurations: ModelConfiguration(url: url))
}()

public struct Lesson: View {
    public init() {}

    public var body: some View {
        BirdList().modelContainer(container)
    }
}

struct BirdList: View {
    // Newest first. @Query needs the container from the environment, which
    // is why it lives in a view inside .modelContainer.
    @Query(sort: \Bird.seen, order: .reverse) private var birds: [Bird]
    @Environment(\.modelContext) private var context

    let names = ["Robin", "Wren", "Blackbird", "Heron", "Kestrel", "Goldfinch", "Magpie", "Swift"]

    var body: some View {
        NavigationStack {
            List(birds) { bird in
                HStack {
                    Text(bird.name)
                    Spacer()
                    Text(bird.seen, style: .time).foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Birds seen: \(birds.count)")
            .toolbar {
                Button("Saw one", systemImage: "binoculars") {
                    // Only insert. The list updates by itself.
                    context.insert(Bird(name: names.randomElement()!))
                }
            }
            .overlay {
                if birds.isEmpty {
                    ContentUnavailableView("No birds yet", systemImage: "bird",
                                           description: Text("Tap the binoculars."))
                }
            }
        }
        .onAppear {
            // Start with a few, the first time only.
            if birds.isEmpty {
                for (offset, name) in names.prefix(3).enumerated() {
                    context.insert(Bird(name: name, seen: .now.addingTimeInterval(Double(-offset) * 600)))
                }
            }
            print("birds at launch: \(birds.count)")
        }
    }
}

// @Query is for views. In a view model or other non-view code, fetch through
// a context with a FetchDescriptor, as in lesson 120.

#Preview {
    Lesson()
}

// TRY IT: change the sort to \Bird.name, so the list is alphabetical.
