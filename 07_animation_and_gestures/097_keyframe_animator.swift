// 097: KeyframeAnimator
//
// PhaseAnimator moves all values together, one phase at a time. Keyframes
// give each value its own timeline: the height can bounce while the scale
// squashes at its own moments. You describe a struct of values, then a
// KeyframeTrack for each property, made of keyframes such as LinearKeyframe,
// SpringKeyframe and CubicKeyframe, each with a target and a duration.
//
// Run: ./run 97

import SwiftUI

// All the values that change during the animation.
struct BallValues {
    var height = 0.0
    var squash = 1.0      // vertical scale: below 1 is flattened
    var angle = Angle.zero
}

public struct Lesson: View {
    public init() {}

    @State private var jumps = 0

    public var body: some View {
        VStack(spacing: 40) {
            Text("Tap the ball to make it jump.")
                .foregroundStyle(.secondary)

            Image(systemName: "basketball.fill")
                .font(.system(size: 90))
                .foregroundStyle(.orange)
                .keyframeAnimator(initialValue: BallValues(), trigger: jumps) { content, value in
                    content
                        .rotationEffect(value.angle)
                        .scaleEffect(x: 1, y: value.squash, anchor: .bottom)
                        .offset(y: -value.height)
                } keyframes: { _ in
                    // Up quickly, then fall back.
                    KeyframeTrack(\.height) {
                        CubicKeyframe(200, duration: 0.4)
                        CubicKeyframe(0, duration: 0.4)
                        SpringKeyframe(0, duration: 0.3)
                    }
                    // Squash before the jump and on landing.
                    KeyframeTrack(\.squash) {
                        LinearKeyframe(0.7, duration: 0.1)
                        SpringKeyframe(1.0, duration: 0.3)
                        LinearKeyframe(1.0, duration: 0.4)
                        LinearKeyframe(0.75, duration: 0.05)
                        SpringKeyframe(1.0, duration: 0.25)
                    }
                    // One full turn while in the air.
                    KeyframeTrack(\.angle) {
                        LinearKeyframe(.zero, duration: 0.1)
                        LinearKeyframe(.degrees(360), duration: 0.7)
                    }
                }
                .frame(height: 320, alignment: .bottom)
                .onTapGesture { jumps += 1 }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a KeyframeTrack for a horizontal offset, so the ball lands a
// little to the right.
