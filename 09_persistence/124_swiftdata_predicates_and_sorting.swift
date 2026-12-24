// 124: #Predicate and SortDescriptor
//
// #Predicate turns a Swift closure into a query the database runs, so only
// matching rows are loaded. SortDescriptor gives the order. A @Query's
// filter is fixed when the view is made, so to filter by changing state, put
// the list in a child view and build its Query in init from the parent's
// values: each change makes a new child, with a new query.
//
// Run: ./run 124

import SwiftData
import SwiftUI

@Model
final class Chore {
    var title: String
    var minutes: Int
    var done: Bool

    init(_ title: String, minutes: Int, done: Bool = false) {
        self.title = title
        self.minutes = minutes
        self.done = done
    }
}

let container: ModelContainer = {
    try? FileManager.default.createDirectory(at: .applicationSupportDirectory,
                                             withIntermediateDirectories: true)
    let url = URL.applicationSupportDirectory.appending(path: "lesson124.store")
    return try! ModelContainer(for: Chore.self, configurations: ModelConfiguration(url: url))
}()

enum Order: String, CaseIterable {
    case title = "Title", shortest = "Shortest", longest = "Longest"

    var descriptors: [SortDescriptor<Chore>] {
        switch self {
        case .title: [SortDescriptor(\.title)]
        // A second descriptor breaks ties.
        case .shortest: [SortDescriptor(\.minutes), SortDescriptor(\.title)]
        case .longest: [SortDescriptor(\.minutes, order: .reverse), SortDescriptor(\.title)]
        }
    }
}

public struct Lesson: View {
    public init() {}

    @State private var search = ""
    @State private var hideDone = false
    @State private var order = Order.title

    public var body: some View {
        NavigationStack {
            VStack {
                Picker("Order", selection: $order) {
                    ForEach(Order.allCases, id: \.self) { Text($0.rawValue) }
                }
                .pickerStyle(.segmented)
                Toggle("Hide done", isOn: $hideDone)
                ChoreList(search: search, hideDone: hideDone, order: order)
            }
            .padding(.horizontal)
            .navigationTitle("Chores")
            .searchable(text: $search, placement: .navigationBarDrawer(displayMode: .always))
        }
        .modelContainer(container)
    }
}

struct ChoreList: View {
    @Query private var chores: [Chore]
    @Environment(\.modelContext) private var context

    init(search: String, hideDone: Bool, order: Order) {
        // Inside #Predicate you write ordinary Swift, but only what can be
        // turned into a database query: comparisons, &&, ||, !, and a few
        // String methods such as localizedStandardContains.
        let predicate = #Predicate<Chore> { chore in
            (search.isEmpty || chore.title.localizedStandardContains(search))
                && (!hideDone || !chore.done)
        }
        _chores = Query(filter: predicate, sort: order.descriptors)
    }

    var body: some View {
        List(chores) { chore in
            HStack {
                Image(systemName: chore.done ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(chore.done ? .green : .secondary)
                    .onTapGesture { chore.done.toggle() }
                Text(chore.title)
                Spacer()
                Text("\(chore.minutes) min").foregroundStyle(.secondary)
            }
        }
        .listStyle(.plain)
        .onAppear {
            // Seed once. fetchCount asks the store without loading objects.
            if (try? context.fetchCount(FetchDescriptor<Chore>())) == 0 {
                for (title, minutes, done) in [("Dishes", 15, false), ("Laundry", 40, true),
                                               ("Vacuum", 25, false), ("Water plants", 5, true),
                                               ("Bins out", 5, false), ("Dust shelves", 20, false)] {
                    context.insert(Chore(title, minutes: minutes, done: done))
                }
            }
            print("chores in the store: \((try? context.fetchCount(FetchDescriptor<Chore>())) ?? 0)")
        }
    }
}

// Some Swift doesn't fit in a predicate. A method of your own, for example,
// can't be turned into SQL, so it is refused:
//     #Predicate<Chore> { $0.title.isShort }   // not supported

#Preview {
    Lesson()
}

// TRY IT: add a "Quick (10 min or less)" toggle that filters on minutes.
