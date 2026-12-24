// 094: Transitions
//
// When a view appears or disappears (an if turns true or false), the change
// can't be animated by interpolating, because there is nothing on one side.
// A transition says how it comes and goes instead: .opacity (the default),
// .scale, .slide, .move(edge:), or several combined. Transitions only run
// when the change is animated, with withAnimation or .animation.
//
// Run: ./run 94

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var showing = true

    public var body: some View {
        VStack(spacing: 20) {
            Button(showing ? "Hide" : "Show") {
                withAnimation(.snappy) { showing.toggle() }
            }
            .buttonStyle(.borderedProminent)

            // A fixed height keeps the button still while views come and go.
            VStack(spacing: 16) {
                if showing {
                    Badge(text: ".opacity", color: .blue)
                        .transition(.opacity)
                    Badge(text: ".scale", color: .green)
                        .transition(.scale)
                    Badge(text: ".move(edge: .leading)", color: .orange)
                        .transition(.move(edge: .leading))
                    Badge(text: ".scale + .opacity", color: .purple)
                        .transition(.scale(scale: 0.2).combined(with: .opacity))
                    // Comes in one way and leaves another.
                    Badge(text: "asymmetric", color: .pink)
                        .transition(.asymmetric(insertion: .move(edge: .trailing),
                                                removal: .move(edge: .bottom).combined(with: .opacity)))
                }
            }
            .frame(height: 400, alignment: .top)
        }
        .padding()
    }
}

struct Badge: View {
    let text: String
    let color: Color

    var body: some View {
        Text(text)
            .font(.headline.monospaced())
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, minHeight: 56)
            .background(color, in: .rect(cornerRadius: 12))
    }
}

#Preview {
    Lesson()
}

// TRY IT: remove withAnimation from the button. The views still come and go,
// but no transition plays.
