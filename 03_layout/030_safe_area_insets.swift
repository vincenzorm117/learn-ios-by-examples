// 030: Safe area insets
//
// Sometimes you add your own bar along an edge, such as a "Buy" button that
// stays at the bottom. If you lay it over a scroll view with a ZStack, the
// last rows hide behind it. .safeAreaInset(edge:) puts the bar at the edge and
// grows the safe area by its height, so the content underneath knows to leave
// room. Content can still scroll behind the bar.
//
// Run: ./run 30

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        // ScrollView (lesson 032) lets content taller than the screen scroll.
        ScrollView {
            VStack(spacing: 10) {
                ForEach(1...30, id: \.self) { n in
                    Text("Row \(n)")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(.background.secondary, in: .rect(cornerRadius: 10))
                }
            }
            .padding(.horizontal)
        }
        // A bar at the top: the first row starts below it.
        .safeAreaInset(edge: .top) {
            Text("Basket: 30 items")
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding()
                .background(.bar)
        }
        // A bar at the bottom: scroll to the end and row 30 stays visible above it.
        .safeAreaInset(edge: .bottom) {
            Button {
                print("buy tapped")
            } label: {
                Text("Buy now").frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .padding()
            .background(.bar)
        }
    }
}

// In UIKit, the same is additionalSafeAreaInsets on a view controller.

// TRY IT: replace .safeAreaInset(edge: .bottom) with
// .overlay(alignment: .bottom), scroll to the end, and compare.
