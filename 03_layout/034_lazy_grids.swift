// 034: LazyVGrid and LazyHGrid
//
// A lazy grid lays out items in rows and columns, and like a lazy stack it
// builds them only as they come on screen. You describe the columns (for
// LazyVGrid) with GridItems: .fixed is an exact width, .flexible shares the
// space, and .adaptive fits as many columns as it can of at least a minimum
// width, so the grid adjusts to the screen.
//
// Run: ./run 34

import SwiftUI

public struct Lesson: View {
    public init() {}

    // Three equal columns.
    private let threeColumns = Array(repeating: GridItem(.flexible(), spacing: 8), count: 3)
    // As many columns of at least 70 points as fit.
    private let adaptive = [GridItem(.adaptive(minimum: 70), spacing: 8)]
    // LazyHGrid takes rows instead: two rows, scrolling sideways.
    private let twoRows = [GridItem(.fixed(60)), GridItem(.fixed(60))]

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Three flexible columns").font(.headline)
                LazyVGrid(columns: threeColumns, spacing: 8) {
                    ForEach(1...6, id: \.self) { n in
                        tile(n, .blue)
                    }
                }

                Text("Adaptive, at least 70 wide").font(.headline)
                LazyVGrid(columns: adaptive, spacing: 8) {
                    ForEach(1...14, id: \.self) { n in
                        tile(n, .orange)
                    }
                }

                Text("LazyHGrid, two rows").font(.headline)
                ScrollView(.horizontal) {
                    LazyHGrid(rows: twoRows, spacing: 8) {
                        ForEach(1...20, id: \.self) { n in
                            tile(n, .green).frame(width: 80)
                        }
                    }
                }
            }
            .padding()
        }
    }

    private func tile(_ n: Int, _ color: Color) -> some View {
        RoundedRectangle(cornerRadius: 10)
            .fill(color.opacity(0.3 + Double(n % 5) * 0.15))
            .frame(height: 60)
            .overlay(Text("\(n)").bold())
    }
}

// In UIKit, UICollectionView with a compositional layout does this job
// (lesson 151).

// TRY IT: rotate the Simulator. The adaptive grid gains columns; the
// three-column grid just gets wider tiles.
