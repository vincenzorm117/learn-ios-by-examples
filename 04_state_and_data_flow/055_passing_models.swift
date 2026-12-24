// 055: Passing models down a hierarchy
//
// Which wrapper a view needs depends on what it does with the data. The owner
// uses @State. A view that only reads takes a plain `let`. One that edits a
// value it doesn't own takes @Binding; one that edits an object, @Bindable.
// A view far from the owner reads the environment. Here a library owns some
// books, and each layer takes only what it needs.
//
// Run: ./run 55

import SwiftUI

@Observable
final class Book: Identifiable {
    let id = UUID()
    var title: String
    var isRead = false

    init(title: String) { self.title = title }
}

@Observable
final class Library {
    var books = [Book(title: "Dune"), Book(title: "Emma"), Book(title: "Ulysses")]
    var readCount: Int { books.filter(\.isRead).count } // computed: tracked too
}

// Edits one book it doesn't own: @Bindable.
struct BookRow: View {
    @Bindable var book: Book

    var body: some View {
        Toggle(book.title, isOn: $book.isRead)
    }
}

// Edits a plain value owned by the parent: @Binding.
struct FilterBar: View {
    @Binding var unreadOnly: Bool

    var body: some View {
        Toggle("Unread only", isOn: $unreadOnly)
            .toggleStyle(.button)
            .buttonStyle(.bordered)
    }
}

// Deep down, far from the owner: reads the library from the environment.
struct ProgressFooter: View {
    @Environment(Library.self) private var library

    var body: some View {
        Text("\(library.readCount) of \(library.books.count) read")
            .font(.headline)
    }
}

public struct Lesson: View {
    // Owns the data: @State.
    @State private var library = Library()
    @State private var unreadOnly = false

    public init() {}

    public var body: some View {
        VStack {
            FilterBar(unreadOnly: $unreadOnly)
            List {
                // Reading books here makes this body depend on the array.
                ForEach(library.books.filter { !unreadOnly || !$0.isRead }) { book in
                    BookRow(book: book)
                }
            }
            ProgressFooter()
        }
        .padding(.vertical)
        .environment(library)
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a BookDetail view that shows a book's title with a plain `let`
// property. Which wrapper would it need to rename the book?
