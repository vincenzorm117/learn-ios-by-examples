// 093: Springs
//
// Real things don't move at a steady speed; they speed up, overshoot and
// settle. A spring animation feels like that. SwiftUI's default animation is
// already a spring. .smooth, .snappy and .bouncy are ready-made springs, and
// .spring(duration:bounce:) lets you tune one. Springs also keep their speed
// when interrupted, so a second tap mid-move looks natural.
//
// Run: ./run 93

import SwiftUI

struct SpringChoice: Identifiable {
    let name: String
    let animation: Animation
    var id: String { name }
}

let choices = [
    SpringChoice(name: ".smooth", animation: .smooth),
    SpringChoice(name: ".snappy", animation: .snappy),
    SpringChoice(name: ".bouncy", animation: .bouncy),
    SpringChoice(name: "bounce 0.7", animation: .spring(duration: 0.8, bounce: 0.7)),
    SpringChoice(name: "linear", animation: .linear(duration: 0.5)),
]

public struct Lesson: View {
    public init() {}

    @State private var atEnd = false

    public var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("Each ball uses a different animation.")
                .font(.headline)
            ForEach(choices) { choice in
                VStack(alignment: .leading, spacing: 4) {
                    Text(choice.name).font(.caption.monospaced())
                    Circle()
                        .fill(.tint)
                        .frame(width: 36)
                        .frame(maxWidth: .infinity, alignment: atEnd ? .trailing : .leading)
                        // Each ball animates the same change its own way.
                        .animation(choice.animation, value: atEnd)
                }
            }
            Button("Move") { atEnd.toggle() }
                .buttonStyle(.borderedProminent)
                .frame(maxWidth: .infinity)
        }
        .padding(30)
    }
}

#Preview {
    Lesson()
}

// TRY IT: add .interpolatingSpring(stiffness: 50, damping: 3), and tap Move
// again while the balls are still moving.
