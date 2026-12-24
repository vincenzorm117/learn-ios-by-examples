// 108: Loading states as an enum
//
// Anything fetched is in one of four states: not asked for yet, on its way,
// here, or failed. One enum with those four cases, instead of separate
// isLoading, data and error properties, makes impossible mixes (loading and
// failed at once) impossible to write. The view simply switches on it.
//
// Run: ./run 108

import SwiftUI

// Generic, so the same enum works for any kind of value.
enum LoadState<Value> {
    case idle
    case loading
    case loaded(Value)
    case failed(String)
}

// A pretend download: waits a moment, then succeeds or throws.
struct FakeError: Error {}

func fetchFruit(shouldFail: Bool) async throws -> [String] {
    try await Task.sleep(for: .seconds(1))
    if shouldFail { throw FakeError() }
    return ["Apple", "Banana", "Cherry", "Damson"]
}

public struct Lesson: View {
    public init() {}

    @State private var state: LoadState<[String]> = .idle

    public var body: some View {
        VStack(spacing: 16) {
            // The whole screen is decided by one switch.
            Group {
                switch state {
                case .idle:
                    ContentUnavailableView("Nothing loaded yet", systemImage: "tray",
                                           description: Text("Tap Load to fetch the fruit."))
                case .loading:
                    ProgressView("Loading...")
                case .loaded(let fruit):
                    List(fruit, id: \.self) { Text($0) }
                case .failed(let message):
                    ContentUnavailableView("Failed", systemImage: "exclamationmark.triangle",
                                           description: Text(message))
                }
            }
            .frame(maxHeight: .infinity)

            HStack {
                Button("Load") { load(shouldFail: false) }
                Button("Load and fail") { load(shouldFail: true) }
                Button("Reset") { state = .idle }
            }
            .buttonStyle(.bordered)
            .disabled(isLoading) // no second request while one is running
        }
        .padding()
    }

    var isLoading: Bool {
        if case .loading = state { true } else { false }
    }

    func load(shouldFail: Bool) {
        state = .loading
        print("state: loading")
        Task {
            do {
                state = .loaded(try await fetchFruit(shouldFail: shouldFail))
                print("state: loaded")
            } catch {
                state = .failed("The fruit could not be fetched.")
                print("state: failed")
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a fifth case, `empty`, for a successful load that returned no
// fruit, and show a different message for it.
