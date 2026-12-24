// 105: Scroll transitions
//
// .scrollTransition changes a view as it scrolls into and out of sight. Its
// closure gets the view and a phase: .identity when fully visible,
// .topLeading or .bottomTrailing as it enters or leaves. phase.value runs
// from -1 through 0 to 1, handy for scaling. .visualEffect is the more
// general tool: it hands you the view's geometry, so the effect can depend on
// exactly where it is. Both only change how the view is drawn, not layout.
//
// Run: ./run 105

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Text("Scroll slowly and watch the edges.")
                    .foregroundStyle(.secondary)
                ForEach(1...20, id: \.self) { n in
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color(hue: Double(n) / 20, saturation: 0.6, brightness: 0.9).gradient)
                        .frame(height: 100)
                        .overlay(Text("Card \(n)").font(.title.bold()).foregroundStyle(.white))
                        // Shrink and fade cards near the top and bottom edges.
                        .scrollTransition { content, phase in
                            content
                                .scaleEffect(phase.isIdentity ? 1 : 0.8)
                                .opacity(phase.isIdentity ? 1 : 0.4)
                                .rotation3DEffect(.degrees(phase.value * 30), axis: (x: 1, y: 0, z: 0))
                        }
                        // Tilt by the card's distance from the middle of the
                        // scroll view, read from its geometry.
                        .visualEffect { content, proxy in
                            let frame = proxy.frame(in: .scrollView)
                            let middle = proxy.bounds(of: .scrollView)?.midY ?? 0
                            return content.hueRotation(.degrees((frame.midY - middle) / 4))
                        }
                }
            }
            .padding()
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: use .scrollTransition(.animated) and compare: the change now
// animates instead of following your finger exactly.
