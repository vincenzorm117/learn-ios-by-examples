// 195: Program: habit tracker
//
// Track daily habits: tick today off, see the last seven days, and keep a
// streak going. The habits are saved with @AppStorage (lesson 053), which
// holds simple values, so the list is encoded to a JSON string through a
// RawRepresentable wrapper. Days are stored as "2026-12-24" strings in the
// user's calendar, which makes "did I do it on this day?" a simple lookup.
// The streak logic is plain functions, easy to test.
//
// Run: ./run 195

import SwiftUI

struct Habit: Codable, Identifiable, Hashable {
    var id = UUID()
    var name: String
    var symbol: String
    var colorIndex: Int
    var doneDays: Set<String> = []
}

// Lets @AppStorage keep [Habit] as one JSON string.
struct HabitList: RawRepresentable {
    var habits: [Habit]
    init(_ habits: [Habit]) { self.habits = habits }

    init?(rawValue: String) {
        guard let data = rawValue.data(using: .utf8),
              let habits = try? JSONDecoder().decode([Habit].self, from: data)
        else { return nil }
        self.habits = habits
    }

    var rawValue: String {
        let data = (try? JSONEncoder().encode(habits)) ?? Data("[]".utf8)
        return String(decoding: data, as: UTF8.self)
    }
}

// MARK: Day logic

let palette: [Color] = [.orange, .green, .blue, .purple, .pink, .teal]

func dayKey(_ date: Date, calendar: Calendar = .current) -> String {
    let parts = calendar.dateComponents([.year, .month, .day], from: date)
    return String(format: "%04d-%02d-%02d", parts.year!, parts.month!, parts.day!)
}

// Days in a row up to today. If today isn't done yet, the streak from
// yesterday still counts: the day isn't over.
func streak(of days: Set<String>, today: Date = .now, calendar: Calendar = .current) -> Int {
    var day = today
    if !days.contains(dayKey(day, calendar: calendar)) {
        day = calendar.date(byAdding: .day, value: -1, to: day)!
    }
    var count = 0
    while days.contains(dayKey(day, calendar: calendar)) {
        count += 1
        day = calendar.date(byAdding: .day, value: -1, to: day)!
    }
    return count
}

func lastSevenDays(from today: Date = .now, calendar: Calendar = .current) -> [Date] {
    (0..<7).reversed().map { calendar.date(byAdding: .day, value: -$0, to: today)! }
}

// MARK: Views

public struct Lesson: View {
    public init() {}

    @AppStorage("lesson195.habits") private var storage = HabitList(sampleHabits())
    @State private var adding = false

    public var body: some View {
        NavigationStack {
            List {
                Section {
                    SummaryView(habits: storage.habits)
                }
                Section("Today") {
                    ForEach($storage.habits) { $habit in
                        HabitRow(habit: $habit)
                    }
                    .onDelete { storage.habits.remove(atOffsets: $0) }
                    .onMove { storage.habits.move(fromOffsets: $0, toOffset: $1) }
                }
            }
            .navigationTitle("Habits")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) { EditButton() }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add Habit", systemImage: "plus") { adding = true }
                }
            }
            .sheet(isPresented: $adding) {
                NewHabitView { storage.habits.append($0) }
                    .presentationDetents([.medium])
            }
            .onAppear {
                let summary = storage.habits.map { "\($0.name): \(streak(of: $0.doneDays))" }
                print("streaks: \(summary.joined(separator: ", "))")
            }
        }
    }
}

// Some history, so the first launch shows streaks.
func sampleHabits() -> [Habit] {
    let calendar = Calendar.current
    func days(_ offsets: [Int]) -> Set<String> {
        Set(offsets.map { dayKey(calendar.date(byAdding: .day, value: -$0, to: .now)!) })
    }
    return [
        Habit(name: "Read 20 pages", symbol: "book.fill", colorIndex: 0, doneDays: days([1, 2, 3, 4, 6])),
        Habit(name: "Walk", symbol: "figure.walk", colorIndex: 1, doneDays: days([0, 1, 2, 3, 4, 5, 6, 7, 8])),
        Habit(name: "Practise Swift", symbol: "swift", colorIndex: 2, doneDays: days([0, 2, 5])),
    ]
}

struct SummaryView: View {
    let habits: [Habit]

    var body: some View {
        let today = dayKey(.now)
        let done = habits.filter { $0.doneDays.contains(today) }.count
        let best = habits.map { streak(of: $0.doneDays) }.max() ?? 0
        HStack(spacing: 20) {
            Gauge(value: Double(done), in: 0...Double(max(habits.count, 1))) {
                Text("Today")
            } currentValueLabel: {
                Text("\(done)/\(habits.count)")
            }
            .gaugeStyle(.accessoryCircularCapacity)
            .tint(.green)
            VStack(alignment: .leading) {
                Text(done == habits.count && !habits.isEmpty ? "All done today!" : "\(habits.count - done) to go today")
                    .font(.headline)
                Label("Best streak: \(best) days", systemImage: "flame.fill")
                    .foregroundStyle(.orange)
            }
        }
        .padding(.vertical, 4)
    }
}

struct HabitRow: View {
    @Binding var habit: Habit

    var body: some View {
        let color = palette[habit.colorIndex % palette.count]
        let todayKey = dayKey(.now)
        let isDone = habit.doneDays.contains(todayKey)
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: habit.symbol)
                    .foregroundStyle(color)
                    .frame(width: 28)
                VStack(alignment: .leading) {
                    Text(habit.name).font(.headline)
                    Text("\(streak(of: habit.doneDays)) day streak")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .contentTransition(.numericText())
                }
                Spacer()
                Button {
                    withAnimation(.snappy) {
                        if isDone { habit.doneDays.remove(todayKey) } else { habit.doneDays.insert(todayKey) }
                    }
                } label: {
                    Image(systemName: isDone ? "checkmark.circle.fill" : "circle")
                        .font(.title)
                        .foregroundStyle(isDone ? color : .secondary)
                        .contentTransition(.symbolEffect(.replace))
                }
                .buttonStyle(.plain)
                .sensoryFeedback(.success, trigger: isDone) { _, new in new }
                .accessibilityLabel(isDone ? "Done today" : "Not done today")
            }
            // The last seven days, oldest first; tap one to fix a missed tick.
            HStack {
                ForEach(lastSevenDays(), id: \.self) { day in
                    let key = dayKey(day)
                    VStack(spacing: 4) {
                        Text(day.formatted(.dateTime.weekday(.narrow)))
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                        Circle()
                            .fill(habit.doneDays.contains(key) ? color : Color.secondary.opacity(0.2))
                            .frame(width: 22, height: 22)
                    }
                    .frame(maxWidth: .infinity)
                    .onTapGesture {
                        if habit.doneDays.contains(key) { habit.doneDays.remove(key) } else { habit.doneDays.insert(key) }
                    }
                }
            }
        }
        .padding(.vertical, 4)
    }
}

struct NewHabitView: View {
    let onAdd: (Habit) -> Void
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var symbol = "star.fill"
    @State private var colorIndex = 0
    private let symbols = ["star.fill", "drop.fill", "bed.double.fill", "leaf.fill", "dumbbell.fill", "music.note"]

    var body: some View {
        NavigationStack {
            Form {
                TextField("Name", text: $name)
                Picker("Symbol", selection: $symbol) {
                    ForEach(symbols, id: \.self) { Image(systemName: $0).tag($0) }
                }
                .pickerStyle(.segmented)
                Picker("Colour", selection: $colorIndex) {
                    ForEach(palette.indices, id: \.self) { index in
                        Circle().fill(palette[index]).frame(width: 20).tag(index)
                    }
                }
                .pickerStyle(.segmented)
            }
            .navigationTitle("New Habit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        onAdd(Habit(name: name.trimmingCharacters(in: .whitespaces), symbol: symbol, colorIndex: colorIndex))
                        dismiss()
                    }
                    .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a "longest streak ever" to each habit, by walking through all
// its days instead of only back from today.
