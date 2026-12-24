// 006: The safe area
//
// Part of the screen is covered by things you don't own: the Dynamic Island
// at the top, the home indicator at the bottom, rounded corners. The safe
// area is the rest. SwiftUI places your views inside it by default, so text
// is never hidden. Backgrounds usually should reach the edges, and
// .ignoresSafeArea() lets a view do that.
//
// Run: ./run 6

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        ZStack {
            // This color is allowed to run under the Dynamic Island and the
            // home indicator.
            Color.orange
                .ignoresSafeArea()

            // GeometryReader (lesson 036) reports the size it is offered, and
            // how far the safe area is inset from each edge.
            GeometryReader { proxy in
                VStack(spacing: 12) {
                    Text("Safe area")
                        .font(.largeTitle.bold())
                    Text("size: \(Int(proxy.size.width)) x \(Int(proxy.size.height))")
                    Text("top inset: \(Int(proxy.safeAreaInsets.top))")
                    Text("bottom inset: \(Int(proxy.safeAreaInsets.bottom))")
                    Text("leading / trailing: \(Int(proxy.safeAreaInsets.leading)) / \(Int(proxy.safeAreaInsets.trailing))")
                }
                .monospacedDigit()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                // The white box fills the safe area exactly. (A style
                // background reaches under the safe area unless told not to;
                // lesson 031 explains why.)
                .background(.white, ignoresSafeAreaEdges: [])
                .onAppear {
                    print("safe area insets:", proxy.safeAreaInsets)
                }
            }
        }
    }
}

// In UIKit the same numbers are view.safeAreaInsets, and Auto Layout anchors
// to view.safeAreaLayoutGuide (lesson 133).

// TRY IT: rotate the Simulator (Command-Left Arrow). The insets move to the
// sides. Then remove .ignoresSafeArea() and see the orange shrink.
