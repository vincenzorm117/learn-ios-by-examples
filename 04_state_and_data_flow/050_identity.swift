// 050: Identity: when state is kept or lost
//
// SwiftUI keeps a view's @State for as long as it thinks it is the same view.
// By default it decides from the view's place in the code: its structural
// identity. The two branches of an `if` are two different views, so switching
// branch throws state away. A modifier that changes (here a tint) keeps it.
// `.id(value)` gives an explicit identity: a new value means a new view.
//
// Run: ./run 50

import SwiftUI

// A little counter with state of its own, so we can see when it is lost.
struct TapCounter: View {
    let label: String
    @State private var taps = 0

    var body: some View {
        Button("\(label): \(taps) taps") { taps += 1 }
            .buttonStyle(.bordered)
            .onAppear { print("\(label) appeared with fresh state") }
    }
}

public struct Lesson: View {
    @State private var isHighlighted = false
    @State private var resetID = 0

    public init() {}

    public var body: some View {
        VStack(spacing: 28) {
            Toggle("Highlight", isOn: $isHighlighted)

            // Two branches: two identities. Toggling resets the count.
            if isHighlighted {
                TapCounter(label: "Branch A").tint(.orange)
            } else {
                TapCounter(label: "Branch B")
            }

            // One view, a changing modifier: the count survives the toggle.
            TapCounter(label: "Same view")
                .tint(isHighlighted ? .orange : .accentColor)

            // An explicit id: changing it makes a brand new view.
            TapCounter(label: "With .id")
                .id(resetID)
            Button("Reset with a new id") { resetID += 1 }
        }
        .padding()
    }
}

#Preview {
    Lesson()
}

// TRY IT: tap every counter a few times, then flip the toggle. Which counts
// survive? Then replace the `if` with a single TapCounter whose label is
// chosen with `isHighlighted ? "A" : "B"`. What happens to its count now?
