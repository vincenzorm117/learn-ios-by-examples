// Worked answers for quiz 9: Persistence
//
// There is often more than one good answer. If the checks pass, yours is fine.

import Foundation
import Security
import SwiftData

// The checks hand you a UserDefaults of its own and an empty temporary
// folder, so nothing here touches real settings or files.

// 1. Add one to the number stored under "launches" and return the new
// number. A missing key counts as 0. (Lesson 117)
func countLaunch(in defaults: UserDefaults) -> Int {
    let count = defaults.integer(forKey: "launches") + 1
    defaults.set(count, forKey: "launches")
    return count
}

// 2. Return the "units" setting, or "metric" if it was never set. Use
// register(defaults:). (Lesson 117)
func units(in defaults: UserDefaults) -> String {
    defaults.register(defaults: ["units": "metric"])
    return defaults.string(forKey: "units") ?? "metric"
}

// 3. Write the text to a file named note.txt in the folder, creating the
// folder if needed. Return true if it worked. (Lesson 118)
func saveNote(_ text: String, in folder: URL) -> Bool {
    do {
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        try text.write(to: folder.appending(path: "note.txt"), atomically: true, encoding: .utf8)
        return true
    } catch {
        return false
    }
}

// 4. Read note.txt back from the folder, or return nil if there is none.
// (Lesson 118)
func readNote(in folder: URL) -> String? {
    try? String(contentsOf: folder.appending(path: "note.txt"), encoding: .utf8)
}

// 5. Return the names of the files in the folder, sorted, or [] if the
// folder doesn't exist. (Lesson 118)
func fileNames(in folder: URL) -> [String] {
    let names = try? FileManager.default.contentsOfDirectory(atPath: folder.path())
    return (names ?? []).sorted()
}

// 6. Save the items as JSON in the file, and load them back. load returns
// [] if the file is missing or can't be decoded. (Lesson 119)
struct Item: Codable, Equatable {
    var title: String
    var done: Bool
}

func save(_ items: [Item], to url: URL) -> Bool {
    guard let data = try? JSONEncoder().encode(items) else { return false }
    return (try? data.write(to: url, options: .atomic)) != nil
}

func load(from url: URL) -> [Item] {
    guard let data = try? Data(contentsOf: url) else { return [] }
    return (try? JSONDecoder().decode([Item].self, from: data)) ?? []
}

// 7. Decode an Event whose date is written as ISO 8601 text, such as
// {"name": "Launch", "date": "2026-03-01T09:00:00Z"}. Return nil if it can't
// be decoded. (Lesson 119)
struct Event: Codable, Equatable {
    let name: String
    let date: Date
}

func decodeEvent(_ json: String) -> Event? {
    let decoder = JSONDecoder()
    decoder.dateDecodingStrategy = .iso8601
    return try? decoder.decode(Event.self, from: Data(json.utf8))
}

// The models for challenges 8 to 14.
@Model
final class Author {
    var name: String
    @Relationship(deleteRule: .cascade, inverse: \Book.author)
    var books: [Book] = []

    init(name: String) {
        self.name = name
    }
}

@Model
final class Book {
    var title: String
    var pages: Int
    var finished: Bool
    var author: Author?

    init(title: String, pages: Int, finished: Bool = false) {
        self.title = title
        self.pages = pages
        self.finished = finished
    }
}

// 8. Make a container for Author and Book that keeps everything in memory.
// (Lesson 125)
func makeContainer() -> ModelContainer {
    let configuration = ModelConfiguration(isStoredInMemoryOnly: true)
    return try! ModelContainer(for: Author.self, Book.self, configurations: configuration)
}

// 9. Insert a book for each (title, pages) pair. (Lesson 122)
@MainActor
func addBooks(_ books: [(String, Int)], to context: ModelContext) {
    for (title, pages) in books {
        context.insert(Book(title: title, pages: pages))
    }
}

// 10. Return how many books there are, without loading them. (Lesson 124)
@MainActor
func bookCount(in context: ModelContext) -> Int {
    (try? context.fetchCount(FetchDescriptor<Book>())) ?? 0
}

// 11. Return every book's title, sorted by title. (Lesson 120)
@MainActor
func titles(in context: ModelContext) -> [String] {
    let descriptor = FetchDescriptor<Book>(sortBy: [SortDescriptor(\.title)])
    return ((try? context.fetch(descriptor)) ?? []).map(\.title)
}

// 12. Return the titles of unfinished books with at least minPages pages,
// longest first. Use #Predicate and SortDescriptor. (Lesson 124)
@MainActor
func longUnread(in context: ModelContext, minPages: Int) -> [String] {
    let predicate = #Predicate<Book> { !$0.finished && $0.pages >= minPages }
    let descriptor = FetchDescriptor(predicate: predicate, sortBy: [SortDescriptor(\.pages, order: .reverse)])
    return ((try? context.fetch(descriptor)) ?? []).map(\.title)
}

// 13. Insert an author with a book for each title (100 pages each), linked
// through the relationship, and return the author. (Lesson 123)
@MainActor
func addAuthor(_ name: String, titles: [String], to context: ModelContext) -> Author {
    let author = Author(name: name)
    context.insert(author)
    // Appending to the relationship sets each book's author, and inserts the
    // book into the author's context.
    author.books = titles.map { Book(title: $0, pages: 100) }
    return author
}

// 14. Delete the author and save, so that the cascade rule deletes the
// author's books too. (Lesson 123)
@MainActor
func remove(_ author: Author, from context: ModelContext) {
    context.delete(author)
    try? context.save()
}

// 15. Build the Keychain query that finds a generic password by service
// and account. (Lesson 126)
func tokenQuery(service: String, account: String) -> [String: Any] {
    [kSecClass as String: kSecClassGenericPassword,
     kSecAttrService as String: service,
     kSecAttrAccount as String: account]
}

// 16. Turn a Keychain result code into words: "ok" for errSecSuccess,
// "already there" for errSecDuplicateItem, "not found" for
// errSecItemNotFound, and "error N" for anything else. (Lesson 126)
func describe(_ status: OSStatus) -> String {
    switch status {
    case errSecSuccess: "ok"
    case errSecDuplicateItem: "already there"
    case errSecItemNotFound: "not found"
    default: "error \(status)"
    }
}

// 17. Mark the file as excluded from backups. Return true if it worked.
// (Lesson 127)
func excludeFromBackup(_ url: URL) -> Bool {
    var url = url // setResourceValues needs a var
    var values = URLResourceValues()
    values.isExcludedFromBackup = true
    return (try? url.setResourceValues(values)) != nil
}

// 18. Is the file inside the app's Caches folder? (Lesson 127)
func isInCaches(_ url: URL) -> Bool {
    url.standardizedFileURL.path().hasPrefix(URL.cachesDirectory.standardizedFileURL.path())
}

