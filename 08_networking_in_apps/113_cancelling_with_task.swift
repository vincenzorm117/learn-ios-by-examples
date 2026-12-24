// 113: Search as you type with .task(id:)
//
// .task(id: query) runs again each time query changes, and first cancels the
// run before. That is exactly what search-as-you-type needs: a slow, stale
// search for "ap" must not overwrite the results for "apple". Sleeping a
// moment first (debouncing) means a fast typist starts one search, not five.
// Watch the terminal as you type.
//
// Run: ./run 113

import SwiftUI

let fruits = ["Apple", "Apricot", "Avocado", "Banana", "Blackberry", "Blueberry",
              "Cherry", "Coconut", "Date", "Fig", "Grape", "Grapefruit", "Kiwi",
              "Lemon", "Lime", "Mango", "Melon", "Orange", "Papaya", "Peach",
              "Pear", "Pineapple", "Plum", "Raspberry", "Strawberry"]

// A pretend search server that takes its time.
func search(_ query: String) async throws -> [String] {
    try await Task.sleep(for: .seconds(0.6)) // throws if cancelled
    return fruits.filter { $0.localizedStandardContains(query) }
}

public struct Lesson: View {
    public init() {}

    @State private var query = "ap"
    @State private var results: [String] = []
    @State private var isSearching = false

    public var body: some View {
        NavigationStack {
            List(results, id: \.self) { Text($0) }
                .overlay {
                    if isSearching { ProgressView() }
                    else if results.isEmpty { ContentUnavailableView.search(text: query) }
                }
                .navigationTitle("Fruit")
                .searchable(text: $query, placement: .navigationBarDrawer(displayMode: .always))
        }
        .task(id: query) {
            let searched = query
            print("start '\(searched)'")
            isSearching = true
            do {
                // Debounce: if another key arrives within 0.3 s, this task is
                // cancelled while sleeping, and the sleep throws.
                try await Task.sleep(for: .seconds(0.3))
                let found = try await search(searched)
                results = found
                isSearching = false
                print("done  '\(searched)': \(found.count) results")
            } catch {
                // CancellationError: a newer query has taken over. Leave
                // isSearching alone; the newer task owns it now.
                print("cancelled '\(searched)'")
            }
        }
    }
}

// Without .task(id:) you would keep a Task in a property yourself and call
// task.cancel() before starting the next. Cancelling is cooperative: it only
// sets a flag. Task.sleep and URLSession check it and throw; a long loop of
// your own should check Task.isCancelled or call try Task.checkCancellation().

#Preview {
    Lesson()
}

// TRY IT: type "pe" quickly, then delete it. Count the "start" lines and the
// "cancelled" lines in the terminal.
