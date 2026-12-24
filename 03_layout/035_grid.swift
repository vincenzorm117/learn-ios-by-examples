// 035: Grid
//
// Grid (not lazy) lays out rows of cells like a table, and sizes each column
// to fit its widest cell, in every row. Each row is a GridRow. A cell can span
// several columns with .gridCellColumns(), and a view outside any GridRow,
// such as a Divider, spans the whole width. Use it for forms and small tables.
//
// Run: ./run 35

import SwiftUI

public struct Lesson: View {
    public init() {}

    private let scores = [("Ada", 12, 9), ("Grace", 7, 14), ("Alan", 10, 10)]

    public var body: some View {
        VStack(spacing: 40) {
            Grid(alignment: .leading, horizontalSpacing: 20, verticalSpacing: 10) {
                GridRow {
                    Text("Player")
                    Text("Wins")
                    Text("Losses")
                }
                .font(.headline)

                // Outside a GridRow: spans every column.
                Divider()

                ForEach(scores, id: \.0) { name, wins, losses in
                    GridRow {
                        Text(name)
                        Text("\(wins)")
                            .gridColumnAlignment(.trailing) // this whole column aligns right
                        Text("\(losses)")
                    }
                }

                Divider()

                GridRow {
                    Text("Totals: 29 wins, 33 losses")
                        .gridCellColumns(3)   // one cell, three columns wide
                        .foregroundStyle(.secondary)
                }
            }
            .padding()
            .background(.background.secondary, in: .rect(cornerRadius: 14))

            // A keypad: the zero spans two columns.
            Grid(horizontalSpacing: 8, verticalSpacing: 8) {
                ForEach(0..<3) { row in
                    GridRow {
                        ForEach(1...3, id: \.self) { column in
                            key("\(row * 3 + column)")
                        }
                    }
                }
                GridRow {
                    key("0").gridCellColumns(2)
                    key(".")
                }
            }
            .frame(width: 240)
        }
        .padding()
    }

    private func key(_ label: String) -> some View {
        Text(label)
            .font(.title2.bold())
            .frame(maxWidth: .infinity, minHeight: 56)
            .background(.blue.opacity(0.2), in: .rect(cornerRadius: 12))
    }
}

// TRY IT: add a fourth column, "Win %", to the scores table.
