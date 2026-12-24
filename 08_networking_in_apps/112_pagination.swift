// 112: Pagination: loading more at the end
//
// Most APIs return a long list one page at a time. Load the first page, then
// fetch the next when the user nears the end: the last row's .onAppear is a
// simple trigger. Guard against asking twice, and stop when the server says
// there is nothing more.
//
// Run: ./run 112

import SwiftUI

struct Page {
    let items: [String]
    let hasMore: Bool
}

// A pretend API with 65 items, served 20 at a time.
struct ItemsAPI {
    let total = 65
    let pageSize = 20

    func page(_ number: Int) async throws -> Page {
        try await Task.sleep(for: .seconds(0.8))
        let start = number * pageSize
        let end = min(start + pageSize, total)
        let items = (start..<end).map { "Item \($0 + 1)" }
        return Page(items: items, hasMore: end < total)
    }
}

@MainActor
@Observable
final class FeedModel {
    private(set) var items: [String] = []
    private(set) var isLoading = false
    private(set) var hasMore = true
    private var nextPage = 0
    private let api = ItemsAPI()

    func loadMore() async {
        // Already loading, or nothing left: do nothing.
        guard !isLoading, hasMore else { return }
        isLoading = true
        defer { isLoading = false }
        print("fetching page \(nextPage)")
        do {
            let page = try await api.page(nextPage)
            items += page.items // append, never replace
            hasMore = page.hasMore
            nextPage += 1
        } catch {
            print("page failed: \(error)") // a real app would offer Retry
        }
    }
}

public struct Lesson: View {
    public init() {}

    @State private var model = FeedModel()

    public var body: some View {
        NavigationStack {
            List {
                ForEach(model.items, id: \.self) { item in
                    Text(item)
                        .onAppear {
                            // The last row came on screen: time for more.
                            if item == model.items.last {
                                Task { await model.loadMore() }
                            }
                        }
                }
                // The footer row: a spinner while loading, a note at the end.
                if model.isLoading {
                    ProgressView().frame(maxWidth: .infinity)
                } else if !model.hasMore {
                    Text("That's everything: \(model.items.count) items.")
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Feed")
        }
        .task { await model.loadMore() } // the first page
    }
}

#Preview {
    Lesson()
}

// TRY IT: start loading when the fifth-from-last row appears instead, so the
// next page is usually there before the user reaches the end.
