// 069: ProgressView and Gauge
//
// ProgressView shows that work is happening. With no value it spins, for work
// of unknown length; with `value:` and `total:` it fills a bar. A Gauge shows
// where a value sits in a range, like a fuel gauge, with labels for the ends.
// `.gaugeStyle(.accessoryCircular)` gives the round look used in widgets.
// Here a pretend download moves both, driven by a `.task` loop (lesson 049).
//
// Run: ./run 69

import SwiftUI

public struct Lesson: View {
    @State private var downloaded = 0.0   // in megabytes
    private let fileSize = 50.0
    @State private var battery = 0.72

    public init() {}

    public var body: some View {
        VStack(alignment: .leading, spacing: 28) {
            // Unknown length: a spinner, with or without a label.
            HStack(spacing: 20) {
                ProgressView()
                ProgressView("Connecting...")
            }

            // Known length: a bar that fills.
            ProgressView(value: downloaded, total: fileSize) {
                Text("Downloading")
            } currentValueLabel: {
                Text("\(Int(downloaded)) of \(Int(fileSize)) MB")
            }
            .tint(downloaded >= fileSize ? .green : .accentColor)

            // On iPhone, `.progressViewStyle(.circular)` always spins, even with a
            // value. For a ring that fills, use a Gauge, as below.

            Divider()

            // A gauge, with labels for the value and the ends of the range.
            Gauge(value: battery) {
                Text("Battery")
            } currentValueLabel: {
                Text(battery, format: .percent.precision(.fractionLength(0)))
            } minimumValueLabel: {
                Text("0")
            } maximumValueLabel: {
                Text("100")
            }
            .tint(Gradient(colors: [.red, .yellow, .green]))

            HStack(spacing: 24) {
                Gauge(value: battery) {
                    Image(systemName: "battery.75percent")
                } currentValueLabel: {
                    Text("\(Int(battery * 100))")
                }
                .gaugeStyle(.accessoryCircular)

                Gauge(value: downloaded, in: 0...fileSize) {
                    Text("MB")
                }
                .gaugeStyle(.accessoryCircularCapacity)
                .tint(.blue)
            }

            Button("Download again") { downloaded = 0 }
                .buttonStyle(.bordered)
        }
        .padding()
        // A loop that adds a little every tenth of a second. It stops when
        // the view goes away, because the task is cancelled.
        .task {
            while !Task.isCancelled {
                try? await Task.sleep(for: .milliseconds(100))
                if downloaded < fileSize {
                    downloaded = min(downloaded + 1, fileSize)
                    if downloaded == fileSize { print("download finished") }
                }
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a Slider (lesson 061) bound to `battery` and watch both
// battery gauges follow it.
