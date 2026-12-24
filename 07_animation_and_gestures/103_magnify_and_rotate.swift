// 103: Magnify and rotate
//
// Two-finger gestures work the same way as a drag. MagnifyGesture reports
// how far the fingers have pinched apart, as a magnification (1 is no
// change). RotateGesture reports the angle they have turned. Multiply or add
// the gesture's value to what was there before it started. In the Simulator,
// hold Option to get two fingers, and Option-Shift to move them together.
//
// Run: ./run 103

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var scale = 1.0        // after earlier pinches
    @GestureState private var pinch = 1.0 // during this pinch
    @State private var angle = Angle.zero
    @GestureState private var twist = Angle.zero

    public var body: some View {
        VStack(spacing: 30) {
            Image(systemName: "photo.artframe")
                .font(.system(size: 120))
                .foregroundStyle(.tint)
                .frame(width: 280, height: 280)
                .background(.gray.opacity(0.1), in: .rect(cornerRadius: 24))
                .scaleEffect(scale * pinch)
                .rotationEffect(angle + twist)
                .gesture(
                    MagnifyGesture()
                        .updating($pinch) { value, state, _ in
                            state = value.magnification
                        }
                        .onEnded { value in
                            scale *= value.magnification
                        }
                )
                .simultaneousGesture(
                    RotateGesture()
                        .updating($twist) { value, state, _ in
                            state = value.rotation
                        }
                        .onEnded { value in
                            angle += value.rotation
                        }
                )

            Text("Pinch to zoom, twist to rotate.\nIn the Simulator, hold Option.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            Text("scale \(scale * pinch, format: .number.precision(.fractionLength(2))), angle \(Int((angle + twist).degrees))°")
                .monospacedDigit()
            Button("Reset") {
                withAnimation { scale = 1; angle = .zero }
            }
            .buttonStyle(.bordered)
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: keep the scale between 0.5 and 3 with min and max in onEnded.
