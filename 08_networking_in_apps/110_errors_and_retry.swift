// 110: Errors and a Retry button
//
// Networks fail: no signal, a server error, a timeout. Give your errors
// readable messages with LocalizedError, show them in the screen's place,
// and offer a Retry button that simply calls load() again. Here the pretend
// server fails until you switch the toggle off, so you can try both paths.
//
// Run: ./run 110

import SwiftUI

// LocalizedError's errorDescription becomes error.localizedDescription.
enum WeatherError: LocalizedError {
    case offline
    case server(status: Int)

    var errorDescription: String? {
        switch self {
        case .offline: "You seem to be offline."
        case .server(let status): "The server had a problem (status \(status))."
        }
    }
}

struct WeatherService {
    var failing: Bool

    func forecast() async throws -> String {
        try await Task.sleep(for: .seconds(1))
        if failing {
            // Pick one of the two failures at random, to show both messages.
            throw Bool.random() ? WeatherError.offline : WeatherError.server(status: 503)
        }
        return "Sunny, 21°C"
    }
}

@MainActor
@Observable
final class WeatherModel {
    var forecast: String?
    var error: Error?
    var isLoading = false
    var serverFails = true // the toggle on screen
    private(set) var attempts = 0

    func load() async {
        isLoading = true
        error = nil
        attempts += 1
        defer { isLoading = false } // runs however the function exits
        do {
            forecast = try await WeatherService(failing: serverFails).forecast()
        } catch {
            self.error = error
            print("attempt \(attempts) failed: \(error.localizedDescription)")
        }
    }
}

public struct Lesson: View {
    public init() {}

    @State private var model = WeatherModel()

    public var body: some View {
        VStack(spacing: 20) {
            Toggle("Server fails", isOn: $model.serverFails)
                .padding()
                .background(.quaternary, in: .rect(cornerRadius: 12))

            Spacer()
            if model.isLoading {
                ProgressView("Asking the server...")
            } else if let error = model.error {
                // ContentUnavailableView has a slot for actions, like Retry.
                ContentUnavailableView {
                    Label("Could not load the weather", systemImage: "icloud.slash")
                } description: {
                    Text(error.localizedDescription)
                } actions: {
                    Button("Retry") {
                        Task { await model.load() }
                    }
                    .buttonStyle(.borderedProminent)
                }
            } else if let forecast = model.forecast {
                Label(forecast, systemImage: "sun.max.fill")
                    .font(.largeTitle)
                    .symbolRenderingMode(.multicolor)
            }
            Spacer()
            Text("Attempts: \(model.attempts)").foregroundStyle(.secondary)
        }
        .padding()
        .task { await model.load() }
    }
}

#Preview {
    Lesson()
}

// TRY IT: retry by itself, up to three times, waiting one second longer
// each time, before showing the error.
