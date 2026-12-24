// 092: Explicit animation
//
// withAnimation { ... } wraps the state change itself. Every view that
// changes because of it animates, wherever it is on screen, and nothing else
// does. This is usually the clearer choice for a button that changes several
// things at once. The completion: closure runs when the animation finishes.
//
// Run: ./run 92

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var step = 0
    @State private var message = "Tap Next"

    let colors: [Color] = [.red, .orange, .green, .blue]

    public var body: some View {
        VStack(spacing: 30) {
            HStack(spacing: 12) {
                ForEach(0..<4) { i in
                    Capsule()
                        .fill(i <= step ? colors[step] : Color.gray.opacity(0.3))
                        .frame(width: i == step ? 60 : 30, height: 16)
                }
            }
            Text("Step \(step + 1) of 4")
                .font(.title)
            Text(message)
                .foregroundStyle(.secondary)

            Button("Next") {
                // Everything that changes because of `step` animates.
                withAnimation(.easeInOut(duration: 0.5)) {
                    step = (step + 1) % 4
                } completion: {
                    message = "Finished moving to step \(step + 1)"
                    print(message)
                }
            }
            .buttonStyle(.borderedProminent)

            Button("Next, without animation") {
                step = (step + 1) % 4
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: change the duration to 3 seconds and tap Next twice quickly. The
// second animation starts from wherever the first one had got to.
