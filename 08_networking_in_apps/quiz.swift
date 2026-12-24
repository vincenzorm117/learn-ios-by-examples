// Quiz 8: Networking in apps (lessons 107-116)
//
// Replace each todo() with your own code, then run: ./quiz 8
// Check just one challenge, such as number 3: ./quiz 8 3
// Worked answers: quiz_answers.swift, next to this file

import QuizSupport // todo(), check() and expect()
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
    todo()
}

// 2. Return the loaded value, or nil in any other state. (Lesson 108)
func loadedValue(_ state: LoadState<[String]>) -> [String]? {
    todo()
}

// 3. Return the text a screen would show: "Tap Load" when idle,
// "Loading..." while loading, "3 items" (the count) when loaded, and
// "Error: " followed by the message when failed. (Lesson 108)
func statusText(_ state: LoadState<[String]>) -> String {
    todo()
}

// 4. Describe an AsyncImage phase: "loading" for .empty, "image" for
// .success and "failed" for .failure. Cover unknown future phases too.
// (Lesson 107)
func describe(_ phase: AsyncImagePhase) -> String {
    todo()
}

// 5. Return a message for an HTTP status code: 401 gives "Please sign in
// again.", 404 gives "Not found.", 500 to 599 give "The server had a
// problem.", and anything else "Unexpected status N." (Lesson 110)
func message(forStatus status: Int) -> String {
    todo()
}

// 6. Turn the error into the text the screen shows: a LocalizedError's
// errorDescription becomes localizedDescription. Write the errorDescription
// for this error: "You seem to be offline." for .offline, and "Too many
// requests. Try again in N seconds." for .rateLimited. (Lesson 110)
enum APIError: LocalizedError {
    case offline
    case rateLimited(seconds: Int)

    var errorDescription: String? {
        todo()
    }
}

// 7. Did the request succeed? Only an HTTPURLResponse with a status from 200
// to 299 counts. (Lesson 115)
func isSuccess(_ response: URLResponse) -> Bool {
    todo()
}

// 8. Build https://api.example.com/search?q=QUERY&page=PAGE with
// URLComponents, so that spaces and other characters are escaped for you.
// (Lesson 116)
func searchURL(query: String, page: Int) -> URL? {
    todo()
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
    todo()
}

// 10. With pages of pageSize items, which item numbers (counting from 0)
// does page `page` (also counting from 0) hold, out of `total`? The last
// page may be short, and a page past the end is empty. (Lesson 112)
func itemRange(page: Int, pageSize: Int, total: Int) -> Range<Int> {
    todo()
}

// 11. Should the list load more when `item` appears? Yes if it is one of
// the last `threshold` items. (Lesson 112)
func shouldLoadMore(when item: String, appearsIn items: [String], threshold: Int) -> Bool {
    todo()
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
        todo()
    }
}

// 13. A refresh either succeeds with new headlines or fails. Return the new
// headlines on success, and keep the old ones on failure. (Lesson 111)
func afterRefresh(old: [String], result: Result<[String], Error>) -> [String] {
    todo()
}

// 14. The waits before each retry, doubling each time: for 3 attempts and a
// first wait of 1 second, [1, 2, 4]. (Lesson 110)
func retryDelays(attempts: Int, first: Double) -> [Double] {
    todo()
}

// 15. Search as you type: return the items containing the query, ignoring
// case and spaces around the query. An empty query matches everything.
// (Lesson 113)
func search(_ items: [String], for query: String) -> [String] {
    todo()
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
        todo()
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
    todo()
}

// ---------------------------------------------------------------------------
// The checks for your answers. There is nothing to change below.
// ---------------------------------------------------------------------------

check(1, "isLoading") {
    expect(isLoading(.loading), true)
    expect(isLoading(.idle), false)
    expect(isLoading(.loaded(["a"])), false)
    expect(isLoading(.failed("x")), false)
}

check(2, "loadedValue") {
    expect(loadedValue(.loaded(["a", "b"])), ["a", "b"])
    expect(loadedValue(.loading), nil)
    expect(loadedValue(.failed("x")), nil)
}

check(3, "statusText") {
    expect(statusText(.idle), "Tap Load")
    expect(statusText(.loading), "Loading...")
    expect(statusText(.loaded(["a", "b", "c"])), "3 items")
    expect(statusText(.failed("timed out")), "Error: timed out")
}

check(4, "describe") {
    expect(describe(.empty), "loading")
    expect(describe(.success(Image(systemName: "star"))), "image")
    expect(describe(.failure(URLError(.badURL))), "failed")
}

check(5, "message") {
    expect(message(forStatus: 401), "Please sign in again.")
    expect(message(forStatus: 404), "Not found.")
    expect(message(forStatus: 503), "The server had a problem.")
    expect(message(forStatus: 418), "Unexpected status 418.")
}

check(6, "APIError") {
    expect(APIError.offline.localizedDescription, "You seem to be offline.")
    expect(APIError.rateLimited(seconds: 30).localizedDescription, "Too many requests. Try again in 30 seconds.")
}

check(7, "isSuccess") {
    let url = URL(string: "https://example.com")!
    func response(_ status: Int) -> URLResponse {
        HTTPURLResponse(url: url, statusCode: status, httpVersion: nil, headerFields: nil)!
    }
    expect(isSuccess(response(200)), true)
    expect(isSuccess(response(204)), true)
    expect(isSuccess(response(404)), false)
    expect(isSuccess(response(500)), false)
    expect(isSuccess(URLResponse(url: url, mimeType: nil, expectedContentLength: 0, textEncodingName: nil)), false)
}

check(8, "searchURL") {
    expect(searchURL(query: "red fox", page: 2)?.absoluteString, "https://api.example.com/search?q=red%20fox&page=2")
    expect(searchURL(query: "swift", page: 0)?.absoluteString, "https://api.example.com/search?q=swift&page=0")
}

check(9, "decodeQuotes") {
    let json = #"{"quotes": [{"id": 7, "quote": "Less is more.", "author": "Mies"}], "total": 1}"#
    expect(decodeQuotes(Data(json.utf8)), [Quote(id: 7, quote: "Less is more.", author: "Mies")])
    expect(decodeQuotes(Data("not json".utf8)), [])
}

check(10, "itemRange") {
    expect(itemRange(page: 0, pageSize: 20, total: 65), 0..<20)
    expect(itemRange(page: 2, pageSize: 20, total: 65), 40..<60)
    expect(itemRange(page: 3, pageSize: 20, total: 65), 60..<65)
    expect(itemRange(page: 4, pageSize: 20, total: 65).isEmpty, true)
}

check(11, "shouldLoadMore") {
    let items = (1...10).map { "Item \($0)" }
    expect(shouldLoadMore(when: "Item 10", appearsIn: items, threshold: 1), true)
    expect(shouldLoadMore(when: "Item 9", appearsIn: items, threshold: 1), false)
    expect(shouldLoadMore(when: "Item 6", appearsIn: items, threshold: 5), true)
    expect(shouldLoadMore(when: "Item 5", appearsIn: items, threshold: 5), false)
    expect(shouldLoadMore(when: "Other", appearsIn: items, threshold: 5), false)
}

check(12, "FeedModel") {
    let model = FeedModel()
    model.apply(Page(items: ["a", "b"], hasMore: true))
    model.apply(Page(items: ["c"], hasMore: false))
    expect(model.items, ["a", "b", "c"])
    expect(model.hasMore, false)
    expect(model.nextPage, 2)
}

check(13, "afterRefresh") {
    expect(afterRefresh(old: ["old"], result: .success(["new", "newer"])), ["new", "newer"])
    expect(afterRefresh(old: ["old"], result: .failure(URLError(.timedOut))), ["old"])
}

check(14, "retryDelays") {
    expect(retryDelays(attempts: 3, first: 1), [1, 2, 4])
    expect(retryDelays(attempts: 4, first: 0.5), [0.5, 1, 2, 4])
    expect(retryDelays(attempts: 0, first: 1), [])
}

check(15, "search") {
    let fruit = ["Apple", "Apricot", "Banana", "Grape"]
    expect(search(fruit, for: "ap"), ["Apple", "Apricot", "Grape"])
    expect(search(fruit, for: "  BAN "), ["Banana"])
    expect(search(fruit, for: ""), fruit)
    expect(search(fruit, for: "kiwi"), [])
}

check(16, "Cache") {
    let cache = Cache()
    var calls = 0
    let download = { (key: String) -> String in
        calls += 1
        return "image of \(key)"
    }
    expect(cache.value(for: "a", download: download), "image of a")
    expect(cache.value(for: "a", download: download), "image of a")
    expect(cache.value(for: "b", download: download), "image of b")
    expect(calls, 2)
    expect(cache.downloads, 2)
    expect(cache.hits, 1)
}

check(17, "makeService") {
    expect(makeService(live: true) is LiveQuoteService, true)
    expect(makeService(live: false) is MockQuoteService, true)
}

finish()
