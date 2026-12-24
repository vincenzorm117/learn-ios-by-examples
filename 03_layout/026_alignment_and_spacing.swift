// 026: Alignment and spacing
//
// A stack lines its children up along one edge. A VStack aligns them
// horizontally (leading, center, trailing) and an HStack vertically (top,
// center, bottom, or the text baseline). `spacing` sets the gap between
// children; leave it out and SwiftUI picks a gap suited to the two views. An
// alignment guide can shift one child's alignment point.
//
// Run: ./run 26

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 24) {
            // Three VStacks, three alignments.
            HStack(alignment: .top, spacing: 12) {
                column(.leading, "leading")
                column(.center, "center")
                column(.trailing, "trailing")
            }

            // Text baselines line up even when the fonts differ.
            HStack(alignment: .firstTextBaseline) {
                Text("Total").font(.title3)
                Text("42").font(.system(size: 50, weight: .bold))
                Text("items").font(.caption)
            }
            .border(.gray.opacity(0.4))

            // Spacing: none, then a lot.
            HStack(spacing: 0) {
                ForEach(0..<4, id: \.self) { _ in box(.blue) }
            }
            HStack(spacing: 20) {
                ForEach(0..<4, id: \.self) { _ in box(.green) }
            }

            // ZStack alignment places every child in the same corner.
            ZStack(alignment: .bottomTrailing) {
                Rectangle().fill(.orange.opacity(0.3)).frame(width: 200, height: 90)
                Text("bottomTrailing").padding(6)
            }

            // alignmentGuide moves one child's alignment point: here, 30 points in.
            VStack(alignment: .leading) {
                Text("First line")
                Text("Indented line")
                    .alignmentGuide(.leading) { _ in -30 }
                Text("Third line")
            }
            .border(.gray.opacity(0.4))
        }
        .padding()
    }

    private func column(_ alignment: HorizontalAlignment, _ title: String) -> some View {
        VStack(alignment: alignment, spacing: 4) {
            Text(title).bold()
            Text("short")
            Text("a bit longer")
        }
        .padding(8)
        .background(.teal.opacity(0.15))
    }

    private func box(_ color: Color) -> some View {
        RoundedRectangle(cornerRadius: 6).fill(color).frame(width: 44, height: 44)
    }
}

// TRY IT: change the baseline row to `alignment: .bottom`. Why does it look
// worse?
