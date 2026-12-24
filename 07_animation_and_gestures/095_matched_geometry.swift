// 095: matchedGeometryEffect
//
// Sometimes one thing should seem to move from one place to another, even
// though in the code it's two different views: an underline under the chosen
// tab, a thumbnail that grows into a large picture. Give both views the same
// id in the same @Namespace with .matchedGeometryEffect, and when one
// replaces the other, SwiftUI animates the frame between them.
//
// Run: ./run 95

import SwiftUI

public struct Lesson: View {
    public init() {}

    // A namespace keeps these ids apart from ids used anywhere else.
    @Namespace private var space
    @State private var chosen = "Day"
    @State private var expanded = false

    public var body: some View {
        VStack(spacing: 50) {
            // 1. One underline, drawn under whichever word is chosen.
            HStack(spacing: 24) {
                ForEach(["Day", "Week", "Month", "Year"], id: \.self) { word in
                    VStack(spacing: 6) {
                        Text(word)
                            .fontWeight(chosen == word ? .bold : .regular)
                        if chosen == word {
                            Capsule()
                                .frame(height: 3)
                                .matchedGeometryEffect(id: "underline", in: space)
                        } else {
                            Capsule().frame(height: 3).hidden()
                        }
                    }
                    .fixedSize()
                    .onTapGesture {
                        withAnimation(.snappy) { chosen = word }
                    }
                }
            }
            .foregroundStyle(.tint)

            // 2. A small card and a large card share one id, so tapping
            // seems to grow the same card.
            if expanded {
                RoundedRectangle(cornerRadius: 24)
                    .fill(.orange.gradient)
                    .matchedGeometryEffect(id: "card", in: space)
                    .frame(height: 320)
                    .overlay(Text("Tap to shrink").foregroundStyle(.white))
                    .onTapGesture { withAnimation(.spring) { expanded = false } }
            } else {
                HStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.orange.gradient)
                        .matchedGeometryEffect(id: "card", in: space)
                        .frame(width: 80, height: 80)
                        .onTapGesture { withAnimation(.spring) { expanded = true } }
                    Text("Tap the small card, and the words above.")
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding()
        .frame(maxHeight: .infinity, alignment: .top)
        .padding(.top, 60)
    }
}

#Preview {
    Lesson()
}

// TRY IT: remove .matchedGeometryEffect from the large card. Now the two
// cards simply fade, because nothing ties them together.
