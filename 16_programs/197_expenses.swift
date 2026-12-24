// 197: Program: expenses
//
// Track what you spend: add expenses with a category, see this month's
// total, a donut chart by category and a bar chart by day (Swift Charts),
// and a list you can swipe to delete. An @Observable store keeps the
// expenses and saves them as JSON in Application Support whenever they
// change. Money is a Decimal, never a Double, so cents add up exactly, and
// it's formatted in the user's own currency.
//
// Run: ./run 197

import Charts
import SwiftUI

enum Category: String, Codable, CaseIterable, Identifiable {
    case food, transport, home, fun, health, other
    var id: Self { self }

    var name: String { rawValue.capitalized }

    var symbol: String {
        switch self {
        case .food: "fork.knife"
        case .transport: "tram.fill"
        case .home: "house.fill"
        case .fun: "gamecontroller.fill"
        case .health: "cross.case.fill"
        case .other: "tag.fill"
        }
    }

    var color: Color {
        switch self {
        case .food: .orange
        case .transport: .blue
        case .home: .brown
        case .fun: .purple
        case .health: .red
        case .other: .gray
        }
    }
}

struct Expense: Codable, Identifiable {
    var id = UUID()
    var title: String
    var amount: Decimal
    var category: Category
    var date: Date
}

@MainActor @Observable
final class ExpenseStore {
    var expenses: [Expense] = [] {
        didSet { save() }
    }
    private let file = URL.applicationSupportDirectory.appending(path: "197_expenses.json")

    init() {
        if let data = try? Data(contentsOf: file),
           let saved = try? JSONDecoder().decode([Expense].self, from: data) {
            expenses = saved
        } else {
            expenses = Self.samples()
        }
    }

    private func save() {
        try? FileManager.default.createDirectory(at: file.deletingLastPathComponent(), withIntermediateDirectories: true)
        try? JSONEncoder().encode(expenses).write(to: file, options: .atomic)
    }

    // This month's expenses, newest first.
    var thisMonth: [Expense] {
        expenses
            .filter { Calendar.current.isDate($0.date, equalTo: .now, toGranularity: .month) }
            .sorted { $0.date > $1.date }
    }

    var monthTotal: Decimal { thisMonth.reduce(0) { $0 + $1.amount } }

    // Totals per category, biggest first, leaving out empty ones.
    var byCategory: [(category: Category, total: Decimal)] {
        Dictionary(grouping: thisMonth, by: \.category)
            .map { ($0.key, $0.value.reduce(0) { $0 + $1.amount }) }
            .sorted { $0.1 > $1.1 }
    }

    static func samples() -> [Expense] {
        let calendar = Calendar.current
        func daysAgo(_ n: Int) -> Date { calendar.date(byAdding: .day, value: -n, to: .now)! }
        // Keep the samples inside this month, however early in it we are.
        let today = calendar.component(.day, from: .now)
        // Amounts as strings: a literal like 54.20 would pass through Double.
        let items: [(String, String, Category, Int)] = [
            ("Groceries", "54.20", .food, 0), ("Train pass", "32.00", .transport, 1),
            ("Cinema", "12.50", .fun, 1), ("Lunch", "9.80", .food, 2),
            ("Light bulbs", "7.99", .home, 3), ("Pharmacy", "15.25", .health, 4),
            ("Dinner out", "41.00", .food, 5), ("Taxi", "18.40", .transport, 6),
            ("Board game", "29.99", .fun, 8),
        ]
        return items.map { Expense(title: $0.0, amount: Decimal(string: $0.1)!, category: $0.2, date: daysAgo(min($0.3, today - 1))) }
    }
}

let currency = Decimal.FormatStyle.Currency(code: Locale.current.currency?.identifier ?? "USD")

public struct Lesson: View {
    public init() {}

    @State private var store = ExpenseStore()
    @State private var adding = false

    public var body: some View {
        NavigationStack {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("This month").foregroundStyle(.secondary)
                        Text(store.monthTotal, format: currency)
                            .font(.largeTitle.bold())
                            .contentTransition(.numericText())
                    }
                    CategoryChart(data: store.byCategory)
                        .frame(height: 200)
                }
                Section("By day") {
                    Chart(store.thisMonth) { expense in
                        BarMark(
                            x: .value("Day", expense.date, unit: .day),
                            y: .value("Amount", expense.amount)
                        )
                        .foregroundStyle(by: .value("Category", expense.category.name))
                    }
                    .chartForegroundStyleScale(domain: Category.allCases.map(\.name), range: Category.allCases.map(\.color))
                    .chartLegend(.hidden)
                    .frame(height: 140)
                }
                Section("Expenses") {
                    ForEach(store.thisMonth) { expense in
                        ExpenseRow(expense: expense)
                    }
                    .onDelete { offsets in
                        let ids = offsets.map { store.thisMonth[$0].id }
                        store.expenses.removeAll { ids.contains($0.id) }
                    }
                }
            }
            .animation(.default, value: store.monthTotal)
            .navigationTitle("Expenses")
            .toolbar {
                Button("Add Expense", systemImage: "plus") { adding = true }
            }
            .sheet(isPresented: $adding) {
                AddExpenseView { store.expenses.append($0) }
            }
            .onAppear {
                print("month total: \(store.monthTotal.formatted(currency)) in \(store.thisMonth.count) expenses")
            }
        }
    }
}

// A donut chart with a legend of totals beside it.
struct CategoryChart: View {
    let data: [(category: Category, total: Decimal)]

    var body: some View {
        HStack(spacing: 16) {
            Chart(data, id: \.category) { item in
                SectorMark(
                    angle: .value("Total", item.total),
                    innerRadius: .ratio(0.6),
                    angularInset: 2
                )
                .cornerRadius(4)
                .foregroundStyle(item.category.color)
            }
            .frame(width: 150)
            VStack(alignment: .leading, spacing: 6) {
                ForEach(data, id: \.category) { item in
                    HStack {
                        Circle().fill(item.category.color).frame(width: 10)
                        Text(item.category.name).font(.callout)
                        Spacer()
                        Text(item.total, format: currency).font(.callout.monospacedDigit())
                    }
                }
            }
        }
    }
}

struct ExpenseRow: View {
    let expense: Expense

    var body: some View {
        HStack {
            Image(systemName: expense.category.symbol)
                .foregroundStyle(.white)
                .frame(width: 34, height: 34)
                .background(expense.category.color, in: .rect(cornerRadius: 8))
            VStack(alignment: .leading) {
                Text(expense.title)
                Text(expense.date, format: .dateTime.weekday().day().month())
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Text(expense.amount, format: currency).monospacedDigit()
        }
    }
}

struct AddExpenseView: View {
    let onAdd: (Expense) -> Void
    @Environment(\.dismiss) private var dismiss
    @State private var title = ""
    @State private var amount: Decimal?
    @State private var category = Category.food
    @State private var date = Date.now

    var isValid: Bool {
        !title.trimmingCharacters(in: .whitespaces).isEmpty && (amount ?? 0) > 0
    }

    var body: some View {
        NavigationStack {
            Form {
                TextField("What for?", text: $title)
                // A currency field: it parses what the user types as money.
                TextField("Amount", value: $amount, format: currency)
                    .keyboardType(.decimalPad)
                Picker("Category", selection: $category) {
                    ForEach(Category.allCases) { category in
                        Label(category.name, systemImage: category.symbol).tag(category)
                    }
                }
                DatePicker("Date", selection: $date, in: ...Date.now, displayedComponents: .date)
            }
            .navigationTitle("New Expense")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        onAdd(Expense(title: title, amount: amount ?? 0, category: category, date: date))
                        dismiss()
                    }
                    .disabled(!isValid)
                }
            }
        }
        .presentationDetents([.medium, .large])
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a monthly budget with @AppStorage, and show a Gauge of how
// much of it is spent.
