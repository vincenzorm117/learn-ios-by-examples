// 128: Persistence, putting it together
//
// A reading list that uses each kind of storage for what it is good at. The
// books live in SwiftData (lessons 120-124), in this lesson's own store. The
// chosen sort order is a setting, so it goes in UserDefaults (117). Export
// writes the list as JSON to Documents (118, 119), where the Files app could
// see it. Run it, change things, run it again: everything is still there.
//
// Run: ./run 128

import SwiftData
import SwiftUI

@Model
final class ReadingItem {
    var title: String
    var author: String
    var finished: Bool
    var added: Date

    init(title: String, author: String, finished: Bool = false, added: Date = .now) {
        self.title = title
        self.author = author
        self.finished = finished
        self.added = added
    }
}

// A plain Codable copy for export. @Model classes can be made Codable too,
// but a separate struct keeps the file format independent of the database.
struct ExportedItem: Codable {
    let title: String
    let author: String
    let finished: Bool
}

let container: ModelContainer = {
    try? FileManager.default.createDirectory(at: .applicationSupportDirectory,
                                             withIntermediateDirectories: true)
    let url = URL.applicationSupportDirectory.appending(path: "lesson128.store")
    return try! ModelContainer(for: ReadingItem.self, configurations: ModelConfiguration(url: url))
}()

enum ListOrder: String, CaseIterable {
    case newest = "Newest", title = "Title", author = "Author"

    var descriptors: [SortDescriptor<ReadingItem>] {
        switch self {
        case .newest: [SortDescriptor(\.added, order: .reverse)]
        case .title: [SortDescriptor(\.title)]
        case .author: [SortDescriptor(\.author), SortDescriptor(\.title)]
        }
    }
}

public struct Lesson: View {
    public init() {}

    // @AppStorage is UserDefaults with SwiftUI updates (lesson 053).
    @AppStorage("lesson128.sort") private var sort = ListOrder.newest
    @AppStorage("lesson128.hideFinished") private var hideFinished = false
    @State private var exportMessage: String?

    public var body: some View {
        NavigationStack {
            ReadingList(sort: sort, hideFinished: hideFinished)
                .navigationTitle("Reading list")
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Menu("Options", systemImage: "line.3.horizontal.decrease") {
                            Picker("Sort", selection: $sort) {
                                ForEach(ListOrder.allCases, id: \.self) { Text($0.rawValue) }
                            }
                            Toggle("Hide finished", isOn: $hideFinished)
                        }
                    }
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Export", systemImage: "square.and.arrow.up") { export() }
                    }
                }
                .safeAreaInset(edge: .bottom) {
                    if let exportMessage {
                        Text(exportMessage)
                            .font(.footnote)
                            .padding(10)
                            .background(.bar, in: .rect(cornerRadius: 10))
                    }
                }
        }
        .modelContainer(container)
        .onAppear { print("sort: \(sort.rawValue), hide finished: \(hideFinished)") }
    }

    // Fetch everything, copy it into Codable structs, and write a file.
    func export() {
        let context = container.mainContext
        let items = (try? context.fetch(FetchDescriptor<ReadingItem>(sortBy: sort.descriptors))) ?? []
        let exported = items.map { ExportedItem(title: $0.title, author: $0.author, finished: $0.finished) }
        let url = URL.documentsDirectory.appending(path: "reading-list.json")
        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = .prettyPrinted
            try encoder.encode(exported).write(to: url, options: .atomic)
            exportMessage = "Exported \(exported.count) books to Documents/\(url.lastPathComponent)"
        } catch {
            exportMessage = "Export failed: \(error.localizedDescription)"
        }
        print(exportMessage ?? "")
    }
}

struct ReadingList: View {
    @Query private var items: [ReadingItem]
    @Environment(\.modelContext) private var context
    @State private var newTitle = ""

    init(sort: ListOrder, hideFinished: Bool) {
        _items = Query(filter: #Predicate { !hideFinished || !$0.finished }, sort: sort.descriptors)
    }

    var body: some View {
        List {
            Section {
                HStack {
                    TextField("Add a book", text: $newTitle)
                        .onSubmit(add)
                    Button("Add", action: add).disabled(newTitle.isEmpty)
                }
            }
            Section {
                ForEach(items) { item in
                    HStack {
                        Button {
                            item.finished.toggle()
                        } label: {
                            Image(systemName: item.finished ? "checkmark.circle.fill" : "circle")
                                .foregroundStyle(item.finished ? .green : .secondary)
                        }
                        .buttonStyle(.plain)
                        VStack(alignment: .leading) {
                            Text(item.title).strikethrough(item.finished)
                            Text(item.author).font(.caption).foregroundStyle(.secondary)
                        }
                    }
                }
                .onDelete { offsets in
                    for index in offsets { context.delete(items[index]) }
                }
            } footer: {
                Text("Tap a circle to mark a book finished. Swipe to delete.")
            }
        }
        .onAppear(perform: seedOnce)
    }

    func add() {
        let title = newTitle.trimmingCharacters(in: .whitespaces)
        guard !title.isEmpty else { return }
        context.insert(ReadingItem(title: title, author: "Unknown"))
        newTitle = ""
    }

    func seedOnce() {
        guard (try? context.fetchCount(FetchDescriptor<ReadingItem>())) == 0 else { return }
        let samples = [("Middlemarch", "George Eliot", true), ("The Left Hand of Darkness", "Ursula K. Le Guin", false),
                       ("Beloved", "Toni Morrison", false), ("Dune", "Frank Herbert", true)]
        for (offset, sample) in samples.enumerated() {
            context.insert(ReadingItem(title: sample.0, author: sample.1, finished: sample.2,
                                       added: .now.addingTimeInterval(Double(-offset) * 86_400)))
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add an Import button that reads reading-list.json back and inserts
// any book whose title isn't in the list yet.
