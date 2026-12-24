// 193: Program: weather
//
// A small weather app: pick a city and see the current conditions, the next
// 12 hours and a 7-day forecast, in Celsius or Fahrenheit. The data comes
// from a mock service behind a protocol (lesson 115), so it works offline;
// a real app would put a URLSession call to a weather API in its place. The
// view model loads it with async/await and shows loading and error states
// (lesson 108). Temperatures are Measurements, so formatting follows the unit.
//
// Run: ./run 193

import SwiftUI

// MARK: Model

enum Condition: String, CaseIterable {
    case sunny, partlyCloudy, cloudy, rain, storm, snow

    var symbol: String {
        switch self {
        case .sunny: "sun.max.fill"
        case .partlyCloudy: "cloud.sun.fill"
        case .cloudy: "cloud.fill"
        case .rain: "cloud.rain.fill"
        case .storm: "cloud.bolt.rain.fill"
        case .snow: "snowflake"
        }
    }

    var name: String {
        switch self {
        case .sunny: "Sunny"
        case .partlyCloudy: "Partly cloudy"
        case .cloudy: "Cloudy"
        case .rain: "Rain"
        case .storm: "Thunderstorms"
        case .snow: "Snow"
        }
    }
}

struct HourForecast: Identifiable {
    let date: Date
    let celsius: Double
    let condition: Condition
    var id: Date { date }
}

struct DayForecast: Identifiable {
    let date: Date
    let low: Double
    let high: Double
    let condition: Condition
    let chanceOfRain: Double
    var id: Date { date }
}

struct Forecast {
    let city: String
    let now: HourForecast
    let hours: [HourForecast]
    let days: [DayForecast]
}

// MARK: Service

protocol WeatherService: Sendable {
    func forecast(for city: String) async throws -> Forecast
}

struct WeatherError: LocalizedError {
    var errorDescription: String? { "The weather service is not answering." }
}

// Made-up but steady data: the same city always gets the same weather.
struct MockWeatherService: WeatherService {
    func forecast(for city: String) async throws -> Forecast {
        try await Task.sleep(for: .milliseconds(600)) // pretend to be the network
        if city == "Atlantis" { throw WeatherError() }

        var generator = SeededGenerator(seed: UInt64(city.unicodeScalars.reduce(0) { $0 &* 31 &+ Int($1.value) }.magnitude))
        let base = Double.random(in: -2...24, using: &generator)
        let calendar = Calendar.current
        let thisHour = calendar.dateInterval(of: .hour, for: .now)!.start

        let hours = (0..<12).map { offset in
            let date = thisHour.addingTimeInterval(Double(offset) * 3600)
            // Warmer in the afternoon, cooler at night.
            let hour = Double(calendar.component(.hour, from: date))
            let daily = -cos((hour - 3) / 24 * 2 * .pi) * 5
            return HourForecast(date: date, celsius: base + daily, condition: Condition.allCases.randomElement(using: &generator)!)
        }
        let days = (0..<7).map { offset in
            let low = base - Double.random(in: 3...7, using: &generator)
            return DayForecast(
                date: calendar.date(byAdding: .day, value: offset, to: calendar.startOfDay(for: .now))!,
                low: low,
                high: low + Double.random(in: 5...11, using: &generator),
                condition: Condition.allCases.randomElement(using: &generator)!,
                chanceOfRain: Double.random(in: 0...1, using: &generator)
            )
        }
        return Forecast(city: city, now: hours[0], hours: hours, days: days)
    }
}

// A tiny random number generator that repeats for the same seed.
struct SeededGenerator: RandomNumberGenerator {
    var state: UInt64
    init(seed: UInt64) { state = seed | 1 }
    mutating func next() -> UInt64 {
        state ^= state << 13
        state ^= state >> 7
        state ^= state << 17
        return state
    }
}

// MARK: View model

@MainActor @Observable
final class WeatherModel {
    enum State {
        case loading
        case loaded(Forecast)
        case failed(String)
    }

    var state = State.loading
    var city = "Lisbon"
    var useFahrenheit = false
    let cities = ["Lisbon", "Oslo", "Tokyo", "Nairobi", "Atlantis"]
    private let service: any WeatherService

    init(service: any WeatherService = MockWeatherService()) {
        self.service = service
    }

    func load() async {
        state = .loading
        do {
            let forecast = try await service.forecast(for: city)
            state = .loaded(forecast)
            print("loaded \(city): \(forecast.days.count) days, now \(temperature(forecast.now.celsius))")
        } catch {
            state = .failed(error.localizedDescription)
            print("failed for \(city)")
        }
    }

    // Measurement converts and formats, with the unit symbol.
    func temperature(_ celsius: Double) -> String {
        let value = Measurement(value: celsius, unit: UnitTemperature.celsius)
            .converted(to: useFahrenheit ? .fahrenheit : .celsius)
        return value.formatted(.measurement(width: .narrow, usage: .asProvided, numberFormatStyle: .number.precision(.fractionLength(0))))
    }
}

// MARK: Views

public struct Lesson: View {
    public init() {}

    @State private var model = WeatherModel()

    public var body: some View {
        NavigationStack {
            ScrollView {
                switch model.state {
                case .loading:
                    ProgressView("Loading...").padding(.top, 120)
                case .failed(let message):
                    ContentUnavailableView {
                        Label("No forecast", systemImage: "wifi.exclamationmark")
                    } description: {
                        Text(message)
                    } actions: {
                        Button("Try Again") { Task { await model.load() } }
                    }
                    .padding(.top, 60)
                case .loaded(let forecast):
                    ForecastView(forecast: forecast, model: model)
                }
            }
            .background(LinearGradient(colors: [.blue.opacity(0.35), .cyan.opacity(0.1)], startPoint: .top, endPoint: .bottom))
            .navigationTitle(model.city)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    // A menu holding a picker: the title already names the city.
                    Menu {
                        Picker("City", selection: $model.city) {
                            ForEach(model.cities, id: \.self) { Text($0) }
                        }
                    } label: {
                        Label("City", systemImage: "mappin.and.ellipse")
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button(model.useFahrenheit ? "°F" : "°C") { model.useFahrenheit.toggle() }
                }
            }
            .refreshable { await model.load() }
            .task(id: model.city) { await model.load() }
        }
    }
}

struct ForecastView: View {
    let forecast: Forecast
    let model: WeatherModel

    var body: some View {
        VStack(spacing: 16) {
            // Now
            VStack(spacing: 4) {
                Image(systemName: forecast.now.condition.symbol)
                    .symbolRenderingMode(.multicolor)
                    .font(.system(size: 64))
                Text(model.temperature(forecast.now.celsius))
                    .font(.system(size: 72, weight: .thin))
                Text(forecast.now.condition.name).font(.title3)
                if let today = forecast.days.first {
                    Text("H: \(model.temperature(today.high))  L: \(model.temperature(today.low))")
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.vertical)

            // The next 12 hours, side by side.
            Card(title: "Next 12 hours", symbol: "clock") {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 20) {
                        ForEach(forecast.hours) { hour in
                            VStack(spacing: 8) {
                                Text(hour.id == forecast.hours.first?.id ? "Now" : hour.date.formatted(.dateTime.hour()))
                                    .font(.caption)
                                Image(systemName: hour.condition.symbol)
                                    .symbolRenderingMode(.multicolor)
                                    .frame(height: 24)
                                Text(model.temperature(hour.celsius)).bold()
                            }
                        }
                    }
                }
            }

            // Seven days, each with a bar for its range within the week.
            Card(title: "7-day forecast", symbol: "calendar") {
                let weekLow = forecast.days.map(\.low).min() ?? 0
                let weekHigh = forecast.days.map(\.high).max() ?? 1
                ForEach(forecast.days) { day in
                    HStack {
                        Text(Calendar.current.isDateInToday(day.date) ? "Today" : day.date.formatted(.dateTime.weekday(.abbreviated)))
                            .frame(width: 56, alignment: .leading)
                        Image(systemName: day.condition.symbol)
                            .symbolRenderingMode(.multicolor)
                            .frame(width: 30)
                        Text(day.chanceOfRain, format: .percent.precision(.fractionLength(0)))
                            .font(.caption)
                            .foregroundStyle(.cyan)
                            .frame(width: 40)
                            .opacity(day.chanceOfRain > 0.3 ? 1 : 0)
                        Text(model.temperature(day.low)).foregroundStyle(.secondary).frame(width: 40)
                        RangeBar(low: day.low, high: day.high, weekLow: weekLow, weekHigh: weekHigh)
                        Text(model.temperature(day.high)).frame(width: 40)
                    }
                    .font(.callout)
                    if day.id != forecast.days.last?.id { Divider() }
                }
            }
        }
        .padding()
    }
}

// A rounded box with a small header, used for each part of the screen.
struct Card<Content: View>: View {
    let title: String
    let symbol: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label(title.uppercased(), systemImage: symbol)
                .font(.caption)
                .foregroundStyle(.secondary)
            content
        }
        .padding()
        .background(.regularMaterial, in: .rect(cornerRadius: 20))
    }
}

// The day's range as a coloured capsule, placed within the week's range.
struct RangeBar: View {
    let low, high, weekLow, weekHigh: Double

    var body: some View {
        GeometryReader { geometry in
            let span = max(weekHigh - weekLow, 1)
            let start = (low - weekLow) / span * geometry.size.width
            let width = (high - low) / span * geometry.size.width
            Capsule().fill(.quaternary)
            Capsule()
                .fill(LinearGradient(colors: [.cyan, .yellow, .orange], startPoint: .leading, endPoint: .trailing))
                .frame(width: max(width, 6))
                .offset(x: start)
        }
        .frame(height: 6)
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a "feels like" temperature to HourForecast and show it under
// the current temperature.
