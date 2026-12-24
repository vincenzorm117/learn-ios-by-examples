// 109: View models that fetch
//
// Fetching code belongs in a view model, not in the view: an @Observable
// class (lesson 043) that owns the load state and an async load() method.
// Marking it @MainActor means its properties are always changed on the main
// thread, which is where SwiftUI reads them. The waiting itself happens in
// the service, off the main thread, and `await` hands control back here.
//
// Run: ./run 109

import SwiftUI

struct Quote: Identifiable {
    let id: Int
    let text: String
    let author: String
}

// Stands in for a web service. `@concurrent` says the method always runs
// off the main actor, whoever calls it. Without it, where a plain async
// method runs depends on build settings: a new Xcode app is main-actor by
// default and runs nonisolated async methods on the caller's actor.
// (Lesson 115 makes this a protocol with a real URLSession version.)
struct QuoteService {
    @concurrent
    func fetchQuotes() async throws -> [Quote] {
        try await Task.sleep(for: .seconds(1.5)) // pretend network time
        return [
            Quote(id: 1, text: "Simple things should be simple.", author: "Alan Kay"),
            Quote(id: 2, text: "Make it work, make it right, make it fast.", author: "Kent Beck"),
            Quote(id: 3, text: "Premature optimization is the root of all evil.", author: "Donald Knuth"),
        ]
    }
}

@MainActor
@Observable
final class QuotesModel {
    enum State {
        case idle, loading, loaded([Quote]), failed(String)
    }

    private(set) var state = State.idle
    private let service = QuoteService()

    func load() async {
        state = .loading
        print("loading")
        do {
            // The await gives up the main thread while the service works.
            let quotes = try await service.fetchQuotes()
            // Without `await` Swift refuses: the call can suspend.
            // let quotes = service.fetchQuotes() // ERROR: expression is 'async' but is not marked with 'await'
            state = .loaded(quotes)
            print("loaded \(quotes.count) quotes")
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}

public struct Lesson: View {
    public init() {}

    // The view owns its model, so @State keeps it alive across redraws.
    @State private var model = QuotesModel()

    public var body: some View {
        NavigationStack {
            Group {
                switch model.state {
                case .idle, .loading:
                    ProgressView("Fetching quotes...")
                case .loaded(let quotes):
                    List(quotes) { quote in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(quote.text)
                            Text(quote.author).font(.caption).foregroundStyle(.secondary)
                        }
                    }
                case .failed(let message):
                    Text(message)
                }
            }
            .navigationTitle("Quotes")
            .toolbar {
                Button("Reload", systemImage: "arrow.clockwise") {
                    Task { await model.load() }
                }
            }
        }
        // .task starts when the view appears and is cancelled when it goes
        // away (lesson 049), so the fetch never outlives the screen.
        .task { await model.load() }
    }
}

#Preview {
    Lesson()
}

// TRY IT: make fetchQuotes throw an error half of the time (use
// Bool.random()), and tap Reload until you see the failed state.
