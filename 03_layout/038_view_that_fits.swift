// 038: ViewThatFits
//
// ViewThatFits takes several versions of a view, from most to least
// preferred, and shows the first one that fits in the space offered. If none
// fits, it shows the last. It decides from the space, not the device, so the
// same component can adapt inside a narrow column or a wide one. Drag the
// slider to change the width offered.
//
// Run: ./run 38

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var width = 340.0

    public var body: some View {
        VStack(spacing: 28) {
            Text("Width offered: \(Int(width))")
                .monospacedDigit()
            Slider(value: $width, in: 60...360)

            // Three versions of a set of buttons.
            ViewThatFits {
                // 1. Everything in a row, with titles.
                HStack {
                    Button("Reply", systemImage: "arrowshape.turn.up.left") {}
                    Button("Forward", systemImage: "arrowshape.turn.up.right") {}
                    Button("Delete", systemImage: "trash") {}
                }
                // 2. Icons only, in a row.
                HStack {
                    Button("Reply", systemImage: "arrowshape.turn.up.left") {}
                    Button("Forward", systemImage: "arrowshape.turn.up.right") {}
                    Button("Delete", systemImage: "trash") {}
                }
                .labelStyle(.iconOnly)
                // 3. Icons in a column.
                VStack {
                    Button("Reply", systemImage: "arrowshape.turn.up.left") {}
                    Button("Forward", systemImage: "arrowshape.turn.up.right") {}
                    Button("Delete", systemImage: "trash") {}
                }
                .labelStyle(.iconOnly)
            }
            .buttonStyle(.bordered)
            .frame(width: width)
            .border(.red)

            // Text: the full sentence, a short one, or just a word.
            ViewThatFits(in: .horizontal) {
                Text("Your order is on its way and arrives tomorrow")
                Text("Arrives tomorrow")
                Text("Tomorrow")
            }
            .frame(width: width)
            .border(.red)
        }
        .padding()
    }
}

// `in: .horizontal` checks only the width; by default both directions must
// fit. Each candidate is measured at its ideal size, as with fixedSize().

// TRY IT: add a fourth version to the buttons: a Menu with a single
// "ellipsis.circle" icon.
