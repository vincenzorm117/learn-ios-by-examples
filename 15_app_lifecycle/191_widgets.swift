// 191: Widgets
//
// A widget is a small SwiftUI view on the Home Screen, but it doesn't run
// like an app. A widget extension (a separate target) gives the system a
// timeline: a list of entries, each a date and the data to show then. The
// system renders each entry's view at its date, and asks the provider for a
// new timeline when the policy says. The types below build here; a real
// widget needs the extension target, so this lesson previews the view in the
// app, at the sizes the Home Screen uses.
//
// Run: ./run 191

import SwiftUI
import WidgetKit

// An entry: when to show it, and what.
struct WaterEntry: TimelineEntry {
    let date: Date
    let glasses: Int
    let goal: Int
}

// The provider answers the system's three questions.
struct WaterProvider: TimelineProvider {
    // A stand-in while the widget loads, with no real data.
    func placeholder(in context: Context) -> WaterEntry {
        WaterEntry(date: .now, glasses: 4, goal: 8)
    }

    // One entry for the widget gallery.
    func getSnapshot(in context: Context, completion: @escaping (WaterEntry) -> Void) {
        completion(placeholder(in: context))
    }

    // The real thing: entries for the next few hours, then ask again.
    func getTimeline(in context: Context, completion: @escaping (Timeline<WaterEntry>) -> Void) {
        let entries = makeEntries(start: .now, glasses: 3)
        completion(Timeline(entries: entries, policy: .atEnd))
    }
}

// One entry an hour, with the reminder growing as the day goes on.
func makeEntries(start: Date, glasses: Int, hours: Int = 5) -> [WaterEntry] {
    (0..<hours).map { hour in
        WaterEntry(date: start.addingTimeInterval(Double(hour) * 3600), glasses: glasses, goal: 8)
    }
}

struct WaterWidgetView: View {
    let entry: WaterEntry
    // In a widget, read the size from @Environment(\.widgetFamily). That
    // value can't be set from outside, so this preview passes it in.
    var family: WidgetFamily = .systemSmall

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Label("Water", systemImage: "drop.fill").font(.headline).foregroundStyle(.cyan)
            Text("\(entry.glasses) of \(entry.goal)").font(.system(.title, design: .rounded).bold())
            Gauge(value: Double(entry.glasses), in: 0...Double(entry.goal)) {}
                .tint(.cyan)
            if family != .systemSmall {
                Text("Updated \(entry.date, style: .time)").font(.caption).foregroundStyle(.secondary)
            }
        }
        // In a widget, this is the background the system draws behind it.
        .containerBackground(.fill.tertiary, for: .widget)
    }
}

// The widget itself. In the extension it would be marked @main, or listed in
// a WidgetBundle.
struct WaterWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "WaterWidget", provider: WaterProvider()) { entry in
            WaterWidgetView(entry: entry)
        }
        .configurationDisplayName("Water")
        .description("Glasses of water today.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

public struct Lesson: View {
    public init() {}

    @State private var glasses = 3

    public var body: some View {
        let entry = makeEntries(start: .now, glasses: glasses)[0]
        ScrollView {
            VStack(spacing: 20) {
                // Approximate Home Screen sizes on a 6.3-inch iPhone.
                WaterWidgetView(entry: entry, family: .systemSmall)
                    .padding()
                    .frame(width: 170, height: 170)
                    .background(.fill.tertiary, in: .rect(cornerRadius: 22))
                WaterWidgetView(entry: entry, family: .systemMedium)
                    .padding()
                    .frame(width: 364, height: 170)
                    .background(.fill.tertiary, in: .rect(cornerRadius: 22))
                Stepper("Glasses: \(glasses)", value: $glasses, in: 0...8)
                    .padding(.horizontal)
                Text("In the real app, changing the data calls WidgetCenter.shared.reloadAllTimelines() so the widget asks for a new timeline.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal)
            }
            .padding(.vertical)
        }
        .onAppear {
            let entries = makeEntries(start: .now, glasses: glasses)
            print("a timeline of \(entries.count) entries, one an hour")
        }
    }
}

// To make it real: File > New > Target > Widget Extension. The extension is
// a separate process, so it can't read the app's memory; share data through
// an App Group container (a shared UserDefaults suite or folder).
// Interactive widgets use Button(intent:) with an App Intent (lesson 192).

// TRY IT: add .systemLarge to the families and preview it at 364 x 382.
