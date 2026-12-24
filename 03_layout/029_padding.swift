// 029: Padding
//
// .padding() adds space around a view, making it bigger by that much. With no
// arguments it uses the system's standard amount (16 points on iPhone). You can
// pad some edges only, by any amount, or give each edge its own value with
// EdgeInsets. Padding is the usual way to keep content off the screen's edges.
//
// Run: ./run 29

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 18) {
            sample("no padding")

            sample("padding()")
                .padding()
                .background(.orange.opacity(0.3))

            sample("padding(30)")
                .padding(30)
                .background(.orange.opacity(0.3))

            sample("padding(.horizontal, 40)")
                .padding(.horizontal, 40)
                .background(.orange.opacity(0.3))

            sample("padding([.top, .leading], 24)")
                .padding([.top, .leading], 24)
                .background(.orange.opacity(0.3))

            // A different value on each edge.
            sample("EdgeInsets")
                .padding(EdgeInsets(top: 4, leading: 50, bottom: 20, trailing: 8))
                .background(.orange.opacity(0.3))

            // Negative padding shrinks the space a view claims, so it overlaps.
            sample("padding(-6) overlaps")
                .padding(-6)
                .background(.orange.opacity(0.3))
        }
        .padding()
    }

    private func sample(_ text: String) -> some View {
        Text(text)
            .font(.callout.monospaced())
            .background(.yellow)
    }
}

// In UIKit, padding is the constant in an Auto Layout constraint, or a view's
// directionalLayoutMargins (lesson 133).

// TRY IT: give the whole VStack .padding(.horizontal, 60) instead of
// .padding(). What happens to the long lines?
