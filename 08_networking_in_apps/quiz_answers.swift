// Worked answers for quiz 8: Networking in apps
//
// There is often more than one good answer. If the checks pass, yours is fine.

import SwiftUI

// The load state from lesson 108, used by challenges 1 to 3.
enum LoadState<Value> {
    case idle
    case loading
    case loaded(Value)
    case failed(String)
}

// 1. Is the state .loading? (Lesson 108)
func isLoading(_ state: LoadState<[String]>) -> Bool {
    if case .loading = state { true } else { false }
}

// 2. Return the loaded value, or nil in any other state. (Lesson 108)
func loadedValue(_ state: LoadState<[String]>) -> [String]? {
    if case .loaded(let value) = state { value } else { nil }
}

// 3. Return the text a screen would show: "Tap Load" when idle,
// "Loading..." while loading, "3 items" (the count) when loaded, and
// "Error: " followed by the message when failed. (Lesson 108)
func statusText(_ state: LoadState<[String]>) -> String {
    switch state {
    case .idle: "Tap Load"
    case .loading: "Loading..."
    case .loaded(let items): "\(items.count) items"
    case .failed(let message): "Error: \(message)"
    }
}

// 4. Describe an AsyncImage phase: "loading" for .empty, "image" for
// .success and "failed" for .failure. Cover unknown future phases too.
// (Lesson 107)
func describe(_ phase: AsyncImagePhase) -> String {
    switch phase {
    case .empty: "loading"
    case .success: "image"
    case .failure: "failed"
    @unknown default: "loading"
    }
}

// 5. Return a message for an HTTP status code: 401 gives "Please sign in
// again.", 404 gives "Not found.", 500 to 599 give "The server had a
// problem.", and anything else "Unexpected status N." (Lesson 110)
func message(forStatus status: Int) -> String {
    switch status {
    case 401: "Please sign in again."
    case 404: "Not found."
    case 500...599: "The server had a problem."
    default: "Unexpected status \(status)."
    }
}

// 6. Turn the error into the text the screen shows: a LocalizedError's
// errorDescription becomes localizedDescription. Write the errorDescription
// for this error: "You seem to be offline." for .offline, and "Too many
// requests. Try again in N seconds." for .rateLimited. (Lesson 110)
enum APIError: LocalizedError {
    case offline
    case rateLimited(seconds: Int)

    var errorDescription: String? {
        switch self {
        case .offline: "You seem to be offline."
        case .rateLimited(let seconds): "Too many requests. Try again in \(seconds) seconds."
        }
    }
}

// 7. Did the request succeed? Only an HTTPURLResponse with a status from 200
// to 299 counts. (Lesson 115)
func isSuccess(_ response: URLResponse) -> Bool {
    guard let http = response as? HTTPURLResponse else { return false }
    return (200..<300).contains(http.statusCode)
}

// 8. Build https://api.example.com/search?q=QUERY&page=PAGE with
// URLComponents, so that spaces and other characters are escaped for you.
// (Lesson 116)
func searchURL(query: String, page: Int) -> URL? {
    var components = URLComponents(string: "https://api.example.com/search")
    components?.queryItems = [
        URLQueryItem(name: "q", value: query),
        URLQueryItem(name: "page", value: String(page)),
    ]
    return components?.url
}

// 9. Decode JSON like {"quotes": [{"id": 1, "quote": "...", "author": "..."}]}
// into an array of Quote. Return an empty array if the data can't be
// decoded. (Lesson 115)
struct Quote: Codable, Equatable {
    let id: Int
    let quote: String
    let author: String
}

func decodeQuotes(_ data: Data) -> [Quote] {
    struct Response: Codable {
        let quotes: [Quote]
    }
    return (try? JSONDecoder().decode(Response.self, from: data))?.quotes ?? []
}

// 10. With pages of pageSize items, which item numbers (counting from 0)
// does page `page` (also counting from 0) hold, out of `total`? The last
// page may be short, and a page past the end is empty. (Lesson 112)
func itemRange(page: Int, pageSize: Int, total: Int) -> Range<Int> {
    let start = min(page * pageSize, total)
    let end = min(start + pageSize, total)
    return start..<end
}

// 11. Should the list load more when `item` appears? Yes if it is one of
// the last `threshold` items. (Lesson 112)
func shouldLoadMore(when item: String, appearsIn items: [String], threshold: Int) -> Bool {
    guard let index = items.firstIndex(of: item) else { return false }
    return index >= items.count - threshold
}

// 12. The view model from lesson 112, without the network. Write apply,
// which adds a page's items to the end, records whether there are more,
// and moves nextPage on by one. (Lessons 109 and 112)
struct Page {
    let items: [String]
    let hasMore: Bool
}

@MainActor
@Observable
final class FeedModel {
    private(set) var items: [String] = []
    private(set) var hasMore = true
    private(set) var nextPage = 0

    func apply(_ page: Page) {
        items += page.items
        hasMore = page.hasMore
        nextPage += 1
    }
}

// 13. A refresh either succeeds with new headlines or fails. Return the new
// headlines on success, and keep the old ones on failure. (Lesson 111)
func afterRefresh(old: [String], result: Result<[String], Error>) -> [String] {
    switch result {
    case .success(let headlines): headlines
    case .failure: old
    }
}

// 14. The waits before each retry, doubling each time: for 3 attempts and a
// first wait of 1 second, [1, 2, 4]. (Lesson 110)
func retryDelays(attempts: Int, first: Double) -> [Double] {
    (0..<attempts).map { first * Double(1 << $0) }
}

// 15. Search as you type: return the items containing the query, ignoring
// case and spaces around the query. An empty query matches everything.
// (Lesson 113)
func search(_ items: [String], for query: String) -> [String] {
    let trimmed = query.trimmingCharacters(in: .whitespaces)
    if trimmed.isEmpty { return items }
    return items.filter { $0.localizedStandardContains(trimmed) }
}

// 16. The cache from lesson 114, as a plain class so it can be checked
// without await. value(for:download:) returns the cached value and counts a
// hit, or calls download, stores the result and counts a download.
// (Lesson 114)
final class Cache {
    private var stored: [String: String] = [:]
    private(set) var hits = 0
    private(set) var downloads = 0

    func value(for key: String, download: (String) -> String) -> String {
        if let value = stored[key] {
            hits += 1
            return value
        }
        downloads += 1
        let value = download(key)
        stored[key] = value
        return value
    }
}

// 17. Return the live service or the mock, as lesson 115's toggle does.
// (Lesson 115)
protocol QuoteService: Sendable {
    func quotes() async throws -> [Quote]
}

struct LiveQuoteService: QuoteService {
    func quotes() async throws -> [Quote] {
        let url = URL(string: "https://dummyjson.com/quotes")!
        let (data, _) = try await URLSession.shared.data(from: url)
        return decodeQuotes(data)
    }
}

struct MockQuoteService: QuoteService {
    func quotes() async throws -> [Quote] {
        [Quote(id: 1, quote: "Hello", author: "Test")]
    }
}

func makeService(live: Bool) -> any QuoteService {
    live ? LiveQuoteService() : MockQuoteService()
}

