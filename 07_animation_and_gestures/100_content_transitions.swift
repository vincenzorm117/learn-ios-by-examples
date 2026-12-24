// 100: Content transitions
//
// A transition (lesson 094) animates a view coming and going. A content
// transition animates a view whose content changes in place, such as a Text
// with a new string. .contentTransition(.numericText()) rolls the digits like
// a counter, and .interpolate blends one string's letters into the next. As
// with other animations, the change needs withAnimation or .animation.
//
// Run: ./run 100

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var score = 1024
    @State private var isDay = true

    public var body: some View {
        VStack(spacing: 40) {
            Text("\(score)")
                .font(.system(size: 80, weight: .bold, design: .rounded))
                .monospacedDigit()
                // value: tells it whether the number went up or down, so the digits
                // roll the right way.
                .contentTransition(.numericText(value: Double(score)))

            HStack {
                Button("-10") { withAnimation { score -= 10 } }
                Button("+1") { withAnimation { score += 1 } }
                Button("+100") { withAnimation { score += 100 } }
                Button("No animation") { score += 1 }
            }
            .buttonStyle(.bordered)

            Text(isDay ? "Good morning" : "Good night")
                .font(.largeTitle)
                .fontWeight(isDay ? .light : .heavy)
                .contentTransition(.interpolate)
                .onTapGesture {
                    withAnimation(.smooth(duration: 1)) { isDay.toggle() }
                }
            Text("Tap the greeting")
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: show a price with Text(price, format: .currency(code: "EUR")) and
// the same content transition.
