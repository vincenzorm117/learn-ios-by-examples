// 040: Scroll targets
//
// A carousel needs three things. containerRelativeFrame sizes each card as a
// fraction of the scroll view, not the screen. scrollTargetBehavior makes the
// scrolling stop on a card instead of anywhere. scrollPosition binds the card
// in view to a value, so you can read it and set it. Swipe the cards, or tap
// the buttons.
//
// Run: ./run 40

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var current: Int? = 1

    public var body: some View {
        VStack(spacing: 24) {
            Text("Card \(current ?? 0) of 8")
                .font(.headline)
                .monospacedDigit()

            ScrollView(.horizontal) {
                LazyHStack(spacing: 12) {
                    ForEach(1...8, id: \.self) { n in
                        RoundedRectangle(cornerRadius: 24)
                            .fill(Color(hue: Double(n) / 8, saturation: 0.5, brightness: 0.95).gradient)
                            .overlay(Text("\(n)").font(.system(size: 80, weight: .bold, design: .rounded)))
                            // Each card is the scroll view's width, less the margins.
                            .containerRelativeFrame(.horizontal)
                    }
                }
                // Marks the cards as the places scrolling can stop.
                .scrollTargetLayout()
            }
            // Leave a peek of the next card on each side.
            .contentMargins(.horizontal, 32, for: .scrollContent)
            .scrollTargetBehavior(.viewAligned)
            .scrollPosition(id: $current)
            .scrollIndicators(.hidden)
            // A ScrollView takes all the height it can; this keeps it short.
            .frame(height: 240)

            HStack(spacing: 20) {
                Button("Previous", systemImage: "chevron.left") {
                    withAnimation { current = max(1, (current ?? 1) - 1) }
                }
                Button("Next", systemImage: "chevron.right") {
                    withAnimation { current = min(8, (current ?? 1) + 1) }
                }
            }
            .buttonStyle(.bordered)

            // Two per screen: count 2, span 1.
            ScrollView(.horizontal) {
                HStack(spacing: 10) {
                    ForEach(1...6, id: \.self) { n in
                        RoundedRectangle(cornerRadius: 12)
                            .fill(.orange.opacity(0.2 + Double(n) * 0.1))
                            .overlay(Text("half \(n)"))
                            .containerRelativeFrame(.horizontal, count: 2, spacing: 10)
                    }
                }
            }
            .contentMargins(.horizontal, 16, for: .scrollContent)
            .scrollTargetBehavior(.paging)
            .frame(height: 80)
        }
        .onChange(of: current) { old, new in
            print("card changed from \(old ?? 0) to \(new ?? 0)")
        }
    }
}

// .paging stops at every full page of the scroll view. .viewAligned stops
// with a view of the scrollTargetLayout at the leading edge.

// TRY IT: show three cards per page in the second row, with
// containerRelativeFrame(.horizontal, count: 3, spacing: 10).
