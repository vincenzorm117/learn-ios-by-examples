// 102: DragGesture
//
// For gestures that change over time, attach a gesture value with .gesture.
// DragGesture reports the finger's translation as it moves. .onChanged runs
// on every move and .onEnded when the finger lifts. @GestureState holds a
// value only while the gesture runs, and springs back to its start value by
// itself when it ends, which is just right for "follow the finger, then
// return".
//
// Run: ./run 102

import SwiftUI

public struct Lesson: View {
    public init() {}

    // Resets to .zero by itself when the drag ends.
    @GestureState private var springOffset = CGSize.zero
    // An ordinary @State remembers where the second card was left.
    @State private var position = CGSize.zero
    @State private var dragStart = CGSize.zero

    public var body: some View {
        VStack(spacing: 60) {
            Card(text: "Drag me: I spring back", color: .orange)
                .offset(springOffset)
                .animation(.bouncy, value: springOffset)
                .gesture(
                    DragGesture()
                        // updating writes to the @GestureState while dragging.
                        .updating($springOffset) { value, state, _ in
                            state = value.translation
                        }
                )

            Card(text: "Drag me: I stay put", color: .blue)
                .offset(position)
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            position = CGSize(width: dragStart.width + value.translation.width,
                                              height: dragStart.height + value.translation.height)
                        }
                        .onEnded { _ in
                            dragStart = position
                            print("dropped at \(Int(position.width)), \(Int(position.height))")
                        }
                )
        }
    }

    // A @GestureState can only be changed through the gesture, never set
    // directly.
    // func reset() { springOffset = .zero } // ERROR: cannot assign to property: 'springOffset' is a get-only property
}

struct Card: View {
    let text: String
    let color: Color

    var body: some View {
        Text(text)
            .font(.headline)
            .foregroundStyle(.white)
            .frame(width: 220, height: 120)
            .background(color.gradient, in: .rect(cornerRadius: 20))
    }
}

#Preview {
    Lesson()
}

// TRY IT: in onEnded, snap the blue card back to the middle if it was
// dropped more than 200 points away.
