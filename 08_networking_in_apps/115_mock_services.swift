// 115: Mock services: a live version and a mock
//
// The view model should not care where its data comes from. Describe the
// service as a protocol, then write two versions: a live one that calls the
// server with URLSession, and a mock that returns canned data at once. The
// mock makes previews, tests and this lesson work offline. Flip the toggle
// to use the real network.
//
// Run: ./run 115

import SwiftUI

// Codable (learn-swift-by-examples covers it) turns JSON into structs. The
// names match the server's JSON keys.
struct Quote: Codable, Identifiable {
    let id: Int
    let quote: String
    let author: String
}

// Sendable, because the service is handed from the main actor to the
// background code that calls it.
protocol QuoteService: Sendable {
    func quotes() async throws -> [Quote]
}

// The real thing. dummyjson.com is a free test API that returns
// {"quotes": [{"id": 1, "quote": "...", "author": "..."}], ...}
struct LiveQuoteService: QuoteService {
    struct Response: Codable {
        let quotes: [Quote]
    }

    func quotes() async throws -> [Quote] {
        let url = URL(string: "https://dummyjson.com/quotes?limit=6")!
        let (data, response) = try await URLSession.shared.data(from: url)
        // A 404 or 500 still "succeeds" as far as URLSession is concerned,
        // so check the HTTP status yourself.
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }
        return try JSONDecoder().decode(Response.self, from: data).quotes
    }
}

// The stand-in: same protocol, no network.
struct MockQuoteService: QuoteService {
    var delay: Duration = .seconds(0.5)

    func quotes() async throws -> [Quote] {
        try await Task.sleep(for: delay)
        return [
            Quote(id: 1, quote: "Talk is cheap. Show me the code.", author: "Linus Torvalds"),
            Quote(id: 2, quote: "Programs must be written for people to read.", author: "Harold Abelson"),
            Quote(id: 3, quote: "First, solve the problem. Then, write the code.", author: "John Johnson"),
        ]
    }
}

@MainActor
@Observable
final class QuotesModel {
    private(set) var quotes: [Quote] = []
    private(set) var message = ""
    // The model only knows the protocol. Any service can be plugged in.
    var service: any QuoteService

    init(service: any QuoteService) {
        self.service = service
    }

    func load() async {
        message = "Loading..."
        do {
            quotes = try await service.quotes()
            message = "\(quotes.count) quotes from \(type(of: service))"
        } catch {
            quotes = []
            message = "Failed: \(error.localizedDescription)"
        }
        print(message)
    }
}

public struct Lesson: View {
    public init() {}

    // The mock by default, so the lesson works without a connection.
    @State private var model = QuotesModel(service: MockQuoteService())
    @State private var useLive = false

    public var body: some View {
        NavigationStack {
            List {
                Section {
                    Toggle("Use the live server", isOn: $useLive)
                } footer: {
                    Text(model.message)
                }
                ForEach(model.quotes) { quote in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(quote.quote)
                        Text(quote.author).font(.caption).foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("Quotes")
        }
        // Runs at first and again whenever the toggle changes.
        .task(id: useLive) {
            model.service = useLive ? LiveQuoteService() : MockQuoteService()
            await model.load()
        }
    }
}

// The lesson starts on the mock, so its preview works offline too.
#Preview {
    Lesson()
}

// TRY IT: write a FailingQuoteService that always throws
// URLError(.notConnectedToInternet), and plug it in to see how the screen
// copes.
