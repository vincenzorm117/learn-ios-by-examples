// 111: Refreshing data
//
// .refreshable (lesson 088) adds pull to refresh to a List and shows the
// spinner for as long as your async closure runs. With a view model, the
// closure just awaits a refresh method. Two good habits: keep showing the old
// data while new data loads, and if a refresh fails, keep the old data and
// show a small note instead of a blank screen.
//
// Run: ./run 111

import SwiftUI

struct Headline: Identifiable {
    let id = UUID()
    let title: String
}

struct NewsService {
    private static let stories = [
        "Local cat elected mayor", "Bridge opens a day early", "Rain expected, again",
        "Library extends hours", "New bakery on Main Street", "Marathon route announced",
        "Swift 7 rumours denied", "Park gets new benches",
    ]

    // After the first load, it fails one time in three, so you can see both.
    func latest(canFail: Bool) async throws -> [Headline] {
        try await Task.sleep(for: .seconds(1))
        if canFail && Int.random(in: 1...3) == 1 { throw URLError(.timedOut) }
        return Self.stories.shuffled().prefix(5).map { Headline(title: $0) }
    }
}

@MainActor
@Observable
final class NewsModel {
    private(set) var headlines: [Headline] = []
    private(set) var lastUpdated: Date?
    private(set) var refreshError: String?
    private let service = NewsService()

    func refresh() async {
        do {
            // headlines is only replaced once the new ones have arrived.
            headlines = try await service.latest(canFail: lastUpdated != nil)
            lastUpdated = .now
            refreshError = nil
            print("refreshed: \(headlines.count) headlines")
        } catch {
            // Keep the old headlines; just say what went wrong.
            refreshError = "Refresh failed: \(error.localizedDescription)"
            print(refreshError ?? "")
        }
    }
}

public struct Lesson: View {
    public init() {}

    @State private var model = NewsModel()

    public var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(model.headlines) { Text($0.title) }
                } footer: {
                    VStack(alignment: .leading) {
                        if let date = model.lastUpdated {
                            Text("Updated \(date.formatted(date: .omitted, time: .standard))")
                        }
                        if let message = model.refreshError {
                            Text(message).foregroundStyle(.red)
                        }
                        Text("Pull down to refresh.")
                    }
                }
            }
            .navigationTitle("Headlines")
            // The spinner stays until refresh() returns.
            .refreshable { await model.refresh() }
            .overlay {
                if model.headlines.isEmpty && model.refreshError == nil {
                    ProgressView()
                }
            }
        }
        .task { await model.refresh() }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a toolbar button that calls refresh() too. Should it show a
// spinner of its own, since there is no pull-down spinner this time?
