// Quiz 9: Persistence (lessons 117-128)
//
// Replace each todo() with your own code, then run: ./quiz 9
// Check just one challenge, such as number 3: ./quiz 9 3
// Worked answers: quiz_answers.swift, next to this file

import QuizSupport // todo(), check() and expect()
import Foundation
import Security
import SwiftData

// The checks hand you a UserDefaults of its own and an empty temporary
// folder, so nothing here touches real settings or files.

// 1. Add one to the number stored under "launches" and return the new
// number. A missing key counts as 0. (Lesson 117)
func countLaunch(in defaults: UserDefaults) -> Int {
    todo()
}

// 2. Return the "units" setting, or "metric" if it was never set. Use
// register(defaults:). (Lesson 117)
func units(in defaults: UserDefaults) -> String {
    todo()
}

// 3. Write the text to a file named note.txt in the folder, creating the
// folder if needed. Return true if it worked. (Lesson 118)
func saveNote(_ text: String, in folder: URL) -> Bool {
    todo()
}

// 4. Read note.txt back from the folder, or return nil if there is none.
// (Lesson 118)
func readNote(in folder: URL) -> String? {
    todo()
}

// 5. Return the names of the files in the folder, sorted, or [] if the
// folder doesn't exist. (Lesson 118)
func fileNames(in folder: URL) -> [String] {
    todo()
}

// 6. Save the items as JSON in the file, and load them back. load returns
// [] if the file is missing or can't be decoded. (Lesson 119)
struct Item: Codable, Equatable {
    var title: String
    var done: Bool
}

func save(_ items: [Item], to url: URL) -> Bool {
    todo()
}

func load(from url: URL) -> [Item] {
    todo()
}

// 7. Decode an Event whose date is written as ISO 8601 text, such as
// {"name": "Launch", "date": "2026-03-01T09:00:00Z"}. Return nil if it can't
// be decoded. (Lesson 119)
struct Event: Codable, Equatable {
    let name: String
    let date: Date
}

func decodeEvent(_ json: String) -> Event? {
    todo()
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
    todo()
}

// 9. Insert a book for each (title, pages) pair. (Lesson 122)
@MainActor
func addBooks(_ books: [(String, Int)], to context: ModelContext) {
    todo()
}

// 10. Return how many books there are, without loading them. (Lesson 124)
@MainActor
func bookCount(in context: ModelContext) -> Int {
    todo()
}

// 11. Return every book's title, sorted by title. (Lesson 120)
@MainActor
func titles(in context: ModelContext) -> [String] {
    todo()
}

// 12. Return the titles of unfinished books with at least minPages pages,
// longest first. Use #Predicate and SortDescriptor. (Lesson 124)
@MainActor
func longUnread(in context: ModelContext, minPages: Int) -> [String] {
    todo()
}

// 13. Insert an author with a book for each title (100 pages each), linked
// through the relationship, and return the author. (Lesson 123)
@MainActor
func addAuthor(_ name: String, titles: [String], to context: ModelContext) -> Author {
    todo()
}

// 14. Delete the author and save, so that the cascade rule deletes the
// author's books too. (Lesson 123)
@MainActor
func remove(_ author: Author, from context: ModelContext) {
    todo()
}

// 15. Build the Keychain query that finds a generic password by service
// and account. (Lesson 126)
func tokenQuery(service: String, account: String) -> [String: Any] {
    todo()
}

// 16. Turn a Keychain result code into words: "ok" for errSecSuccess,
// "already there" for errSecDuplicateItem, "not found" for
// errSecItemNotFound, and "error N" for anything else. (Lesson 126)
func describe(_ status: OSStatus) -> String {
    todo()
}

// 17. Mark the file as excluded from backups. Return true if it worked.
// (Lesson 127)
func excludeFromBackup(_ url: URL) -> Bool {
    todo()
}

// 18. Is the file inside the app's Caches folder? (Lesson 127)
func isInCaches(_ url: URL) -> Bool {
    todo()
}

// ---------------------------------------------------------------------------
// The checks for your answers. There is nothing to change below.
// ---------------------------------------------------------------------------

check(1, "countLaunch") {
    let defaults = freshDefaults()
    expect(countLaunch(in: defaults), 1)
    expect(countLaunch(in: defaults), 2)
    expect(defaults.integer(forKey: "launches"), 2)
}

check(2, "units") {
    let defaults = freshDefaults()
    expect(units(in: defaults), "metric")
    defaults.set("imperial", forKey: "units")
    expect(units(in: defaults), "imperial")
}

check(3, "saveNote") {
    let folder = freshFolder()
    expect(saveNote("Hello", in: folder), true)
    expect(try? String(contentsOf: folder.appending(path: "note.txt"), encoding: .utf8), "Hello")
}

check(4, "readNote") {
    let folder = freshFolder()
    expect(readNote(in: folder), nil)
    try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
    try? "Saved".write(to: folder.appending(path: "note.txt"), atomically: true, encoding: .utf8)
    expect(readNote(in: folder), "Saved")
}

check(5, "fileNames") {
    let folder = freshFolder()
    expect(fileNames(in: folder), [])
    try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
    for name in ["b.txt", "a.txt", "c.json"] {
        try? Data().write(to: folder.appending(path: name))
    }
    expect(fileNames(in: folder), ["a.txt", "b.txt", "c.json"])
}

check(6, "save and load") {
    let url = FileManager.default.temporaryDirectory.appending(path: "quiz9-\(UUID().uuidString).json")
    expect(load(from: url), [])
    let items = [Item(title: "Milk", done: false), Item(title: "Post", done: true)]
    expect(save(items, to: url), true)
    expect(load(from: url), items)
}

check(7, "decodeEvent") {
    let event = decodeEvent(#"{"name": "Launch", "date": "2026-03-01T09:00:00Z"}"#)
    expect(event?.name, "Launch")
    expect(event?.date, Date(timeIntervalSince1970: 1_772_355_600))
    expect(decodeEvent(#"{"name": "Launch", "date": 12}"#), nil)
}

check(8, "makeContainer") {
    let container = makeContainer()
    expect(container.configurations.first?.isStoredInMemoryOnly, true)
}

check(9, "addBooks") {
    let context = ModelContext(makeContainer())
    addBooks([("Emma", 474), ("Dune", 612)], to: context)
    expect((try? context.fetch(FetchDescriptor<Book>()))?.count, 2)
}

check(10, "bookCount") {
    let context = ModelContext(makeContainer())
    expect(bookCount(in: context), 0)
    context.insert(Book(title: "Emma", pages: 474))
    expect(bookCount(in: context), 1)
}

check(11, "titles") {
    let context = ModelContext(makeContainer())
    for title in ["Dune", "Beloved", "Emma"] {
        context.insert(Book(title: title, pages: 100))
    }
    expect(titles(in: context), ["Beloved", "Dune", "Emma"])
}

check(12, "longUnread") {
    let context = ModelContext(makeContainer())
    context.insert(Book(title: "Short", pages: 90))
    context.insert(Book(title: "Long", pages: 600))
    context.insert(Book(title: "Longer", pages: 900))
    context.insert(Book(title: "Read", pages: 800, finished: true))
    expect(longUnread(in: context, minPages: 100), ["Longer", "Long"])
}

check(13, "addAuthor") {
    let context = ModelContext(makeContainer())
    let author = addAuthor("Jane Austen", titles: ["Emma", "Persuasion"], to: context)
    expect(author.books.count, 2)
    expect(author.books.allSatisfy { $0.author?.name == "Jane Austen" }, true)
    expect((try? context.fetchCount(FetchDescriptor<Book>())), 2)
}

check(14, "remove") {
    let context = ModelContext(makeContainer())
    let author = Author(name: "Tolkien")
    context.insert(author)
    author.books = [Book(title: "The Hobbit", pages: 310), Book(title: "Silmarillion", pages: 365)]
    context.insert(Book(title: "Orphan", pages: 10))
    try? context.save()
    remove(author, from: context)
    expect((try? context.fetchCount(FetchDescriptor<Author>())), 0)
    expect((try? context.fetchCount(FetchDescriptor<Book>())), 1)
}

check(15, "tokenQuery") {
    let query = tokenQuery(service: "com.example.app", account: "token")
    expect(query.count, 3)
    expect(query[kSecClass as String] as? String, kSecClassGenericPassword as String)
    expect(query[kSecAttrService as String] as? String, "com.example.app")
    expect(query[kSecAttrAccount as String] as? String, "token")
}

check(16, "describe") {
    expect(describe(errSecSuccess), "ok")
    expect(describe(errSecDuplicateItem), "already there")
    expect(describe(errSecItemNotFound), "not found")
    expect(describe(-50), "error -50")
}

check(17, "excludeFromBackup") {
    let url = FileManager.default.temporaryDirectory.appending(path: "quiz9-\(UUID().uuidString).dat")
    try? Data("x".utf8).write(to: url)
    expect(excludeFromBackup(url), true)
    expect((try? url.resourceValues(forKeys: [.isExcludedFromBackupKey]))?.isExcludedFromBackup, true)
}

check(18, "isInCaches") {
    expect(isInCaches(URL.cachesDirectory.appending(path: "thumb.png")), true)
    expect(isInCaches(URL.documentsDirectory.appending(path: "thumb.png")), false)
}

// Helpers for the checks above.
func freshDefaults() -> UserDefaults {
    let name = "quiz9-\(UUID().uuidString)"
    let defaults = UserDefaults(suiteName: name)!
    defaults.removePersistentDomain(forName: name)
    return defaults
}

func freshFolder() -> URL {
    FileManager.default.temporaryDirectory.appending(path: "quiz9-\(UUID().uuidString)")
}

finish()
