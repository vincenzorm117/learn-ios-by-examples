// 091: Implicit animation
//
// In SwiftUI you don't move views frame by frame. You change state, and the
// view is drawn again in its new form. Add .animation(_:value:) and SwiftUI
// animates from the old form to the new one whenever that value changes:
// sizes, colours, positions, opacity. It's called implicit because the
// animation is attached to the view, not to the change.
//
// Run: ./run 91

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var isBig = false
    @State private var isOn = false

    public var body: some View {
        VStack(spacing: 40) {
            // Animated: every change to isBig animates these modifiers.
            Circle()
                .fill(isBig ? .orange : .blue)
                .frame(width: isBig ? 200 : 100, height: isBig ? 200 : 100)
                .animation(.easeInOut(duration: 0.6), value: isBig)
                .onTapGesture { isBig.toggle() }
            Text("Tap the circle")
                .foregroundStyle(.secondary)

            // Not animated: the same kind of change jumps straight there.
            RoundedRectangle(cornerRadius: 12)
                .fill(isOn ? .green : .gray)
                .frame(width: isOn ? 200 : 100, height: 60)
            Toggle("Change the rectangle (no animation)", isOn: $isOn)
                .padding(.horizontal, 40)
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add .animation(.linear(duration: 2), value: isOn) to the
// rectangle. Then try .bouncy instead of .linear.
