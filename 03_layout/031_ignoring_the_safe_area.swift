// 031: Ignoring the safe area
//
// .ignoresSafeArea() lets a view grow past the safe area (lesson 006). You can
// choose the edges, and the kind of safe area: .container is the screen's
// own (Dynamic Island, home indicator), .keyboard is the space the keyboard
// takes. Backgrounds set with a style, such as .background(.blue), already
// reach under the safe area by themselves; content stays inside it.
//
// Run: ./run 31

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 0) {
            // A header whose color runs up under the Dynamic Island,
            // while its text stays below it.
            Text("Header")
                .font(.largeTitle.bold())
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 30)
                .background(.indigo)   // a style background extends by itself

            // The middle respects the safe area as usual.
            VStack(spacing: 12) {
                Text("Content stays inside the safe area.")
                Text("The header's color runs under the top; the footer's under the bottom.")
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
            .frame(maxHeight: .infinity)

            // A Color view is content, so it must ask to extend: only at the bottom.
            Color.teal
                .frame(height: 60)
                .overlay(Text("Footer").bold())
                .ignoresSafeArea(.container, edges: .bottom)
        }
    }
}

// A view that ignores the keyboard does not move up when it appears:
// .ignoresSafeArea(.keyboard) is useful for a background that should stay put.

// TRY IT: change the footer to .ignoresSafeArea(edges: .top). Why does it now
// stop above the home indicator?
