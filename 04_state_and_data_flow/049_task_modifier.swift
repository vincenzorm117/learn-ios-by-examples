// 049: .task: async work tied to a view
//
// `.task { ... }` starts async work when the view appears and cancels it when
// the view goes away, so you never leak a running job. `.task(id: value)`
// also cancels and starts again whenever the value changes. Here a pretend
// network call (a short sleep) loads a forecast for the chosen city.
//
// Run: ./run 49

import SwiftUI

// Stands in for a real service; section 08 does real networking.
func fetchForecast(for city: String) async throws -> String {
    try await Task.sleep(for: .seconds(1.5)) // throws if the task is cancelled
    let temperatures = ["Oslo": 4, "Cairo": 31, "Lima": 19]
    return "\(temperatures[city] ?? 0)°C and \(city == "Cairo" ? "sunny" : "cloudy")"
}

public struct Lesson: View {
    @State private var city = "Oslo"
    @State private var forecast: String?

    public init() {}

    public var body: some View {
        VStack(spacing: 24) {
            // A segmented picker; section 05 covers pickers.
            Picker("City", selection: $city) {
                ForEach(["Oslo", "Cairo", "Lima"], id: \.self) { Text($0) }
            }
            .pickerStyle(.segmented)

            Group {
                if let forecast {
                    Text(forecast)
                } else {
                    ProgressView("Loading \(city)...")
                }
            }
            .font(.title)
            .frame(height: 100)
        }
        .padding()
        // Runs on appear, and again each time `city` changes. The body of a
        // task in a view runs on the main actor, so it may set @State.
        .task(id: city) {
            // Keep the city this task is for: `city` itself may change while
            // we wait.
            let wanted = city
            forecast = nil
            print("loading \(wanted)")
            do {
                forecast = try await fetchForecast(for: wanted)
                print("loaded \(wanted)")
            } catch {
                // Switching city quickly cancels the old task: you land here.
                print("cancelled \(wanted)")
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: tap Cairo then Lima quickly and read the terminal. Then add a
// one-off `.task { print("appeared") }` and see that it runs only once.
