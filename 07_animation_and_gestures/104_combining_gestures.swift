// 104: Combining gestures
//
// A view can have several gestures, and you choose how they share a touch.
// .simultaneously(with:) lets both run at once, such as dragging while
// rotating. .sequenced(before:) makes the second wait for the first, such as
// "hold, then drag". .exclusively(before:) tries the first and falls back to
// the second only if it fails. A sequenced gesture's value says which stage
// it is in.
//
// Run: ./run 104

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var offset = CGSize.zero
    @State private var isHeld = false
    @State private var last = "nothing yet"

    public var body: some View {
        // Sequenced: the circle only drags after a half-second hold.
        let holdThenDrag = LongPressGesture(minimumDuration: 0.5)
            .sequenced(before: DragGesture())
            .onChanged { value in
                switch value {
                case .first:
                    break // still holding
                case .second(true, let drag):
                    // The hold succeeded; drag is nil until the finger moves.
                    isHeld = true
                    offset = drag?.translation ?? .zero
                default:
                    break
                }
            }
            .onEnded { _ in
                isHeld = false
                withAnimation(.bouncy) { offset = .zero }
            }

        // Exclusive: a double tap wins if it happens; otherwise a single tap.
        let doubleOrSingle = TapGesture(count: 2)
            .onEnded { last = "double tap" }
            .exclusively(before: TapGesture().onEnded { last = "single tap" })

        VStack(spacing: 50) {
            Circle()
                .fill(isHeld ? .green : .blue)
                .frame(width: 120)
                .scaleEffect(isHeld ? 1.2 : 1)
                .animation(.snappy, value: isHeld)
                .offset(offset)
                .gesture(holdThenDrag)
            Text("Hold the circle, then drag it.")
                .foregroundStyle(.secondary)

            RoundedRectangle(cornerRadius: 20)
                .fill(.orange.gradient)
                .frame(width: 220, height: 100)
                .overlay(Text("Tap or double-tap").foregroundStyle(.white))
                .gesture(doubleOrSingle)
            Text("Last: \(last)")
                .monospaced()
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: lesson 103 used .simultaneousGesture for pinch and rotate. Rewrite
// it as one MagnifyGesture().simultaneously(with: RotateGesture()).
