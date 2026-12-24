// 123: Relationships between models
//
// A property whose type is another model, or an array of them, is a
// relationship. SwiftData keeps both sides in step: add a book to an
// author's books and the book's author is set too. @Relationship says what
// happens on delete: .cascade deletes the author's books with the author;
// the default, .nullify, would leave them with no author.
//
// Run: ./run 123

import SwiftData
import SwiftUI

@Model
final class Author {
    var name: String
    // inverse names the property on the other side, so the two stay linked.
    @Relationship(deleteRule: .cascade, inverse: \Book.author)
    var books: [Book] = []

    init(name: String) {
        self.name = name
    }
}

@Model
final class Book {
    var title: String
    var author: Author? // to-one relationships are optional

    init(title: String) {
        self.title = title
    }
}

let container: ModelContainer = {
    try? FileManager.default.createDirectory(at: .applicationSupportDirectory,
                                             withIntermediateDirectories: true)
    let url = URL.applicationSupportDirectory.appending(path: "lesson123.store")
    // Listing Author is enough: SwiftData finds Book through the relationship.
    return try! ModelContainer(for: Author.self, configurations: ModelConfiguration(url: url))
}()

public struct Lesson: View {
    public init() {}

    public var body: some View {
        Library().modelContainer(container)
    }
}

struct Library: View {
    @Query(sort: \Author.name) private var authors: [Author]
    @Query private var allBooks: [Book]
    @Environment(\.modelContext) private var context

    var body: some View {
        NavigationStack {
            List {
                ForEach(authors) { author in
                    Section {
                        // The relationship is an ordinary array to read.
                        ForEach(author.books.sorted { $0.title < $1.title }) { book in
                            Text(book.title)
                        }
                        Button("Add a book", systemImage: "plus") {
                            let book = Book(title: "Book \(author.books.count + 1)")
                            author.books.append(book) // also sets book.author
                            print("\(book.title) by \(book.author?.name ?? "nobody")")
                        }
                    } header: {
                        HStack {
                            Text(author.name)
                            Spacer()
                            Button("Delete", role: .destructive) {
                                context.delete(author) // and, by cascade, the books
                            }
                            .font(.caption)
                        }
                    }
                }
            }
            .navigationTitle("Library")
            .safeAreaInset(edge: .bottom) {
                Text("In the store: \(authors.count) authors, \(allBooks.count) books")
                    .padding(8)
                    .background(.bar, in: .capsule)
            }
            .toolbar {
                Button("Reset", systemImage: "arrow.counterclockwise") { reset() }
            }
        }
        .onAppear {
            if authors.isEmpty { reset() }
            print("authors: \(authors.map(\.name))")
        }
    }

    func reset() {
        // Delete every author; the cascade rule deletes their books.
        for author in (try? context.fetch(FetchDescriptor<Author>())) ?? [] {
            context.delete(author)
        }
        let austen = Author(name: "Jane Austen")
        context.insert(austen)
        austen.books = [Book(title: "Emma"), Book(title: "Persuasion")]
        let tolkien = Author(name: "J. R. R. Tolkien")
        context.insert(tolkien)
        tolkien.books = [Book(title: "The Hobbit")]
        try? context.save() // the cascade is carried out when the context saves
    }
}

#Preview {
    Lesson()
}

// TRY IT: change the delete rule to .nullify, delete an author, and watch
// the book count at the bottom. Where did the books go?
