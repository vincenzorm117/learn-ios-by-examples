// 065: DatePicker
//
// A DatePicker edits a Date through a binding. `displayedComponents` limits
// it to the date, the time, or both, and `in:` limits the range, such as "from
// today on". `.datePickerStyle` picks the look: `.compact` (a button that
// opens a calendar), `.graphical` (a full calendar on the page) or `.wheel`.
// A Date is a moment in time; format it for people with `.formatted(...)`.
//
// Run: ./run 65

import SwiftUI

public struct Lesson: View {
    @State private var arrival = Date.now
    @State private var alarm = Calendar.current.date(bySettingHour: 7, minute: 30, second: 0, of: .now) ?? .now
    @State private var birthday = Calendar.current.date(from: DateComponents(year: 1990, month: 6, day: 15)) ?? .now

    // Arrival: from today to 90 days ahead.
    private var nextNinetyDays: ClosedRange<Date> {
        let start = Calendar.current.startOfDay(for: .now)
        return start...Calendar.current.date(byAdding: .day, value: 90, to: start)!
    }

    public init() {}

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Compact: the default on iPhone, date and time.
                DatePicker("Birthday", selection: $birthday, displayedComponents: .date)
                DatePicker("Alarm", selection: $alarm, displayedComponents: .hourAndMinute)

                // Graphical, limited to a range: days outside it are gray.
                Text("Arrival").font(.headline)
                DatePicker("Arrival", selection: $arrival, in: nextNinetyDays, displayedComponents: .date)
                    .datePickerStyle(.graphical)

                VStack(alignment: .leading, spacing: 4) {
                    Text("Arriving \(arrival.formatted(date: .complete, time: .omitted))")
                    Text("Alarm at \(alarm.formatted(date: .omitted, time: .shortened))")
                    Text("Born \(birthday.formatted(.dateTime.day().month(.wide).year()))")
                }
                .foregroundStyle(.secondary)
            }
            .padding()
        }
        .onChange(of: arrival) { print("arrival: \(arrival.formatted(date: .abbreviated, time: .omitted))") }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a departure DatePicker in the `.wheel` style whose range starts
// at the arrival date, so it can't be earlier.
