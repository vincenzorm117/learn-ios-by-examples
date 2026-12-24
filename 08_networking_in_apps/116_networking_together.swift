// 116: Networking, putting it together
//
// A book search screen that uses the whole section: a service protocol with
// a live Open Library version and an offline mock (lesson 115), a view model
// on the main actor (109), a load state with Retry (108, 110), search as you
// type with .task(id:) (113), pull to refresh (111), more pages at the end of
// the list (112) and covers with AsyncImage (107). Search for "fail" to see
// the error screen.
//
// Run: ./run 116

import SwiftUI

// MARK: Model and services

struct Book: Identifiable, Hashable {
    let id: String
    let title: String
    let author: String
    let year: Int?
    let coverURL: URL?
}

struct BookPage {
    let books: [Book]
    let hasMore: Bool
}

protocol BookService: Sendable {
    func search(_ query: String, page: Int) async throws -> BookPage
}

// openlibrary.org's free search API. Pages there start at 1.
struct LiveBookService: BookService {
    let pageSize = 20

    struct Response: Decodable {
        struct Doc: Decodable {
            let key: String
            let title: String
            let author_name: [String]?
            let first_publish_year: Int?
            let cover_i: Int?
        }
        let numFound: Int
        let docs: [Doc]
    }

    func search(_ query: String, page: Int) async throws -> BookPage {
        // URLComponents escapes the query text for you ("a b" becomes "a%20b").
        var components = URLComponents(string: "https://openlibrary.org/search.json")!
        components.queryItems = [
            URLQueryItem(name: "q", value: query.isEmpty ? "swift" : query),
            URLQueryItem(name: "page", value: String(page + 1)),
            URLQueryItem(name: "limit", value: String(pageSize)),
            URLQueryItem(name: "fields", value: "key,title,author_name,first_publish_year,cover_i"),
        ]
        let (data, response) = try await URLSession.shared.data(from: components.url!)
        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        let decoded = try JSONDecoder().decode(Response.self, from: data)
        let books = decoded.docs.map { doc in
            Book(id: doc.key, title: doc.title,
                 author: doc.author_name?.first ?? "Unknown",
                 year: doc.first_publish_year,
                 coverURL: doc.cover_i.flatMap { URL(string: "https://covers.openlibrary.org/b/id/\($0)-S.jpg") })
        }
        return BookPage(books: books, hasMore: (page + 1) * pageSize < decoded.numFound)
    }
}

// Offline: thirty classics, ten to a page.
struct MockBookService: BookService {
    static let catalog: [(String, String, Int)] = [
        ("Pride and Prejudice", "Jane Austen", 1813), ("Emma", "Jane Austen", 1815),
        ("Frankenstein", "Mary Shelley", 1818), ("Moby-Dick", "Herman Melville", 1851),
        ("Jane Eyre", "Charlotte Brontë", 1847), ("Wuthering Heights", "Emily Brontë", 1847),
        ("Great Expectations", "Charles Dickens", 1861), ("Bleak House", "Charles Dickens", 1853),
        ("Little Women", "Louisa May Alcott", 1868), ("Middlemarch", "George Eliot", 1871),
        ("Anna Karenina", "Leo Tolstoy", 1878), ("War and Peace", "Leo Tolstoy", 1869),
        ("Crime and Punishment", "Fyodor Dostoevsky", 1866), ("The Idiot", "Fyodor Dostoevsky", 1869),
        ("Dracula", "Bram Stoker", 1897), ("The Time Machine", "H. G. Wells", 1895),
        ("The War of the Worlds", "H. G. Wells", 1898), ("Treasure Island", "Robert Louis Stevenson", 1883),
        ("Kidnapped", "Robert Louis Stevenson", 1886), ("Alice's Adventures in Wonderland", "Lewis Carroll", 1865),
        ("The Adventures of Tom Sawyer", "Mark Twain", 1876), ("Huckleberry Finn", "Mark Twain", 1884),
        ("The Picture of Dorian Gray", "Oscar Wilde", 1890), ("Heart of Darkness", "Joseph Conrad", 1899),
        ("Around the World in Eighty Days", "Jules Verne", 1872), ("Twenty Thousand Leagues", "Jules Verne", 1870),
        ("The Count of Monte Cristo", "Alexandre Dumas", 1844), ("The Three Musketeers", "Alexandre Dumas", 1844),
        ("Madame Bovary", "Gustave Flaubert", 1857), ("Les Misérables", "Victor Hugo", 1862),
    ]
    let pageSize = 10

    func search(_ query: String, page: Int) async throws -> BookPage {
        try await Task.sleep(for: .seconds(0.7))
        if query.lowercased() == "fail" { throw URLError(.notConnectedToInternet) }
        let matches = Self.catalog.filter {
            query.isEmpty || $0.0.localizedStandardContains(query) || $0.1.localizedStandardContains(query)
        }
        let slice = matches.dropFirst(page * pageSize).prefix(pageSize)
        let books = slice.map { Book(id: $0.0, title: $0.0, author: $0.1, year: $0.2, coverURL: nil) }
        return BookPage(books: books, hasMore: (page + 1) * pageSize < matches.count)
    }
}

// MARK: View model

@MainActor
@Observable
final class BookSearchModel {
    enum Status: Equatable {
        case idle, loading, loaded, failed(String)
    }

    var service: any BookService = MockBookService()
    private(set) var status = Status.idle
    private(set) var books: [Book] = []
    private(set) var hasMore = false
    private(set) var isLoadingMore = false
    private var query = ""
    private var nextPage = 0

    // A new search: start again from page 0.
    func search(_ query: String) async {
        self.query = query
        status = .loading
        await reload()
    }

    // Used by search, Retry and pull to refresh. Old results stay on screen
    // until new ones arrive.
    func reload() async {
        do {
            let page = try await service.search(query, page: 0)
            books = page.books
            hasMore = page.hasMore
            nextPage = 1
            status = .loaded
            print("'\(query)': \(books.count) books, more: \(hasMore)")
        } catch is CancellationError {
            // A newer search replaced this one: say nothing.
        } catch {
            books = []
            status = .failed(error.localizedDescription)
        }
    }

    func loadMore() async {
        guard hasMore, !isLoadingMore, status == .loaded else { return }
        isLoadingMore = true
        defer { isLoadingMore = false }
        if let page = try? await service.search(query, page: nextPage) {
            books += page.books
            hasMore = page.hasMore
            nextPage += 1
            print("page \(nextPage): now \(books.count) books")
        }
    }
}

// MARK: Views

public struct Lesson: View {
    public init() {}

    @State private var model = BookSearchModel()
    @State private var query = ""
    @State private var useLive = false

    public var body: some View {
        NavigationStack {
            content
                .navigationTitle("Books")
                .searchable(text: $query, placement: .navigationBarDrawer(displayMode: .always),
                            prompt: "Title or author")
                .toolbar {
                    Toggle("Live", systemImage: "network", isOn: $useLive)
                }
        }
        // A new query, or a new service: search again, after a short pause.
        .task(id: "\(query)|\(useLive)") {
            model.service = useLive ? LiveBookService() : MockBookService()
            do { try await Task.sleep(for: .seconds(0.3)) } catch { return }
            await model.search(query)
        }
    }

    @ViewBuilder var content: some View {
        switch model.status {
        case .idle:
            ProgressView("Searching...").frame(maxHeight: .infinity)
        case .loading where model.books.isEmpty:
            ProgressView("Searching...").frame(maxHeight: .infinity)
        case .failed(let message):
            ContentUnavailableView {
                Label("Search failed", systemImage: "wifi.slash")
            } description: {
                Text(message)
            } actions: {
                Button("Retry") { Task { await model.reload() } }
                    .buttonStyle(.borderedProminent)
            }
        default:
            if model.books.isEmpty {
                ContentUnavailableView.search(text: query)
            } else {
                list
            }
        }
    }

    var list: some View {
        List {
            ForEach(model.books) { book in
                BookRow(book: book)
                    .onAppear {
                        if book == model.books.last { Task { await model.loadMore() } }
                    }
            }
            if model.isLoadingMore {
                ProgressView().frame(maxWidth: .infinity)
            }
        }
        .refreshable { await model.reload() }
    }
}

struct BookRow: View {
    let book: Book

    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: book.coverURL) { image in
                image.resizable().scaledToFill()
            } placeholder: {
                // Shown while loading, and also when coverURL is nil (the mock).
                Image(systemName: "book.closed").foregroundStyle(.secondary)
            }
            .frame(width: 36, height: 52)
            .background(.quaternary)
            .clipShape(.rect(cornerRadius: 4))

            VStack(alignment: .leading, spacing: 2) {
                Text(book.title).font(.headline).lineLimit(2)
                Text(book.author).font(.subheadline).foregroundStyle(.secondary)
                if let year = book.year {
                    Text(String(year)).font(.caption).foregroundStyle(.tertiary)
                }
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: show the number of matches in the navigation title, such as
// "Books (14)". Where must the number come from for the live service?
