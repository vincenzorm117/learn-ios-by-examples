// 008: Previews
//
// A #Preview block shows a view in Xcode's canvas, next to the code, without
// running the app. Xcode builds just this file's module, runs it in a hidden
// preview process, and updates the canvas as you type. Each #Preview is one
// entry in the canvas, with an optional name and traits such as orientation.
// Previews cost nothing at run time: they are left out of the app itself.
//
// Run: ./run 8

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 16) {
            WeatherCard(city: "Lisbon", degrees: 24, symbol: "sun.max.fill")
            WeatherCard(city: "Oslo", degrees: -3, symbol: "snowflake")
            Text("Open this file in Xcode to see the previews below in the canvas.")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding()
    }
}

// A small view is easy to preview on its own, with any data you like.
struct WeatherCard: View {
    let city: String
    let degrees: Int
    let symbol: String

    var body: some View {
        HStack {
            Image(systemName: symbol)
                .symbolRenderingMode(.multicolor)
                .foregroundStyle(.cyan) // for the parts with no color of their own
                .font(.largeTitle)
                .frame(width: 50) // so the names line up
            Text(city)
                .font(.title2)
            Spacer()
            Text("\(degrees)°")
                .font(.title.bold())
        }
        .padding()
        .background(.background.secondary, in: .rect(cornerRadius: 16))
    }
}

// The canvas shows each of these. In Xcode: Editor > Canvas, or
// Option-Command-Return. Without Xcode, ./run is your preview.

#Preview {
    Lesson()
}

#Preview("One card", traits: .sizeThatFitsLayout) {
    WeatherCard(city: "Cairo", degrees: 35, symbol: "sun.haze.fill")
        .padding()
}

#Preview("Landscape", traits: .landscapeLeft) {
    Lesson()
}

#Preview("Dark") {
    Lesson()
        .preferredColorScheme(.dark)
}

// TRY IT: add a preview that shows a WeatherCard with a very long city name.
// What happens to the text?
