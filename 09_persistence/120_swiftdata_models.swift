// 120: SwiftData models and the container
//
// SwiftData stores objects in a database for you. Put @Model on a class and
// its stored properties become columns. A ModelContainer is the database;
// .modelContainer(...) on a view hands it to everything inside, which reach
// it through the model context in the environment. Insert objects into the
// context and SwiftData saves them. Run the lesson twice: the visits add up.
//
// Run: ./run 120

import SwiftData
import SwiftUI

// @Model makes this a persistent class. It must be a class, because the
// context tracks each object and its changes.
@Model
final class Visit {
    var date: Date
    var note: String

    init(date: Date = .now, note: String) {
        self.date = date
        self.note = note
    }
}

// Each lesson in this section keeps its own store file, so they never mix.
// By default SwiftData uses Application Support/default.store. A
// ModelContainer is Sendable, so a global let is fine.
let container: ModelContainer = {
    let url = URL.applicationSupportDirectory.appending(path: "lesson120.store")
    try? FileManager.default.createDirectory(at: .applicationSupportDirectory,
                                             withIntermediateDirectories: true)
    let configuration = ModelConfiguration(url: url)
    do {
        return try ModelContainer(for: Visit.self, configurations: configuration)
    } catch {
        fatalError("Could not open the store: \(error)") // a broken install
    }
}()

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VisitsView()
            // Everything inside can now reach the container. The short form
            // for the default store is .modelContainer(for: Visit.self).
            .modelContainer(container)
    }
}

struct VisitsView: View {
    // The context is where you insert, fetch and delete.
    @Environment(\.modelContext) private var context
    @State private var visits: [Visit] = []

    var body: some View {
        NavigationStack {
            List(visits) { visit in
                VStack(alignment: .leading) {
                    Text(visit.note)
                    Text(visit.date.formatted()).font(.caption).foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Visits: \(visits.count)")
            .toolbar {
                Button("Add", systemImage: "plus") {
                    context.insert(Visit(note: "Tapped Add"))
                    fetch()
                }
            }
        }
        .onAppear {
            context.insert(Visit(note: "Opened the lesson"))
            fetch()
        }
    }

    // A FetchDescriptor says what to fetch and in what order. Fetching by
    // hand like this, you must remember to do it again after each change.
    // Lesson 121's @Query does it for you.
    func fetch() {
        let newestFirst = FetchDescriptor<Visit>(sortBy: [SortDescriptor(\.date, order: .reverse)])
        visits = (try? context.fetch(newestFirst)) ?? []
        print("\(visits.count) visits in \(container.configurations.first?.url.lastPathComponent ?? "")")
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a `var rating = 3` property to Visit and run again. SwiftData
// migrates the store by itself for simple changes like this one.
