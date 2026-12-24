// 028: Spacer
//
// A Spacer is an empty view that grows to take the free space in a stack,
// pushing the other views apart. In an HStack it grows sideways, in a VStack
// up and down. Several spacers share the free space equally. Spacer(minLength:)
// keeps at least some gap when space runs out.
//
// Run: ./run 28

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 16) {
            // Push to the edges.
            HStack {
                Text("Left")
                Spacer()
                Text("Right")
            }
            .rowStyle()

            // Push to one side.
            HStack {
                Spacer()
                Text("Pushed right")
            }
            .rowStyle()

            // Center between two spacers.
            HStack {
                Spacer()
                Text("Centered")
                Spacer()
            }
            .rowStyle()

            // Three spacers, four views: equal gaps.
            HStack {
                Text("A")
                Spacer()
                Text("B")
                Spacer()
                Text("C")
                Spacer()
                Text("D")
            }
            .rowStyle()

            // A minimum gap, even when the text is long.
            HStack {
                Text("A very long title that wants all of the room in this row")
                    .lineLimit(1)
                Spacer(minLength: 40)
                Text("40+")
            }
            .rowStyle()

            // In a VStack, a spacer pushes the button to the bottom.
            VStack {
                Text("Top of the card")
                Spacer()
                Button("At the bottom") {}
                    .buttonStyle(.borderedProminent)
            }
            .frame(maxWidth: .infinity, minHeight: 200)
            .padding()
            .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 14))
        }
        .padding()
    }
}

extension View {
    fileprivate func rowStyle() -> some View {
        padding(10).background(.teal.opacity(0.15), in: .rect(cornerRadius: 8))
    }
}

// .frame(maxWidth: .infinity, alignment: .trailing) often does the job of a
// single Spacer, with one view fewer.

// TRY IT: in the "A B C D" row, replace the second Spacer with nothing. Where
// does the free space go?
