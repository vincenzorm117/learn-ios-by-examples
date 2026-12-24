// 071: NavigationStack
//
// Most iPhone apps move between screens by pushing a new one on top, with a
// back button to return. In SwiftUI the container that does this is
// NavigationStack. Put the first screen inside it, give the screen a title
// with .navigationTitle, and use NavigationLink to push the next one.
// UIKit's equivalent is UINavigationController (lesson 142).
//
// Run: ./run 71

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        // One NavigationStack goes around the root screen, not around every
        // screen. Screens pushed later are shown inside the same stack.
        NavigationStack {
            List {
                // The simplest link: a label and the view to push.
                NavigationLink("Planets") {
                    DetailScreen(title: "Planets", symbol: "globe.europe.africa")
                }
                NavigationLink("Stars") {
                    DetailScreen(title: "Stars", symbol: "star")
                }
                NavigationLink {
                    DetailScreen(title: "Moons", symbol: "moon")
                } label: {
                    // The label can be any view.
                    Label("Moons", systemImage: "moon.fill")
                }
            }
            // The title belongs to the screen inside the stack, not to the
            // stack itself. A large title shrinks into the bar as you scroll.
            .navigationTitle("Sky")
        }
    }
}

struct DetailScreen: View {
    let title: String
    let symbol: String

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: symbol)
                .font(.system(size: 80))
                .foregroundStyle(.tint)
            Text("The back button at the top left was added for you.")
                .multilineTextAlignment(.center)
                .padding()
        }
        .navigationTitle(title)
        // .inline puts a small title in the bar, as most detail screens do.
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a NavigationLink inside DetailScreen that pushes a third
// screen. Then swipe from the left edge to go back, as well as tapping Back.
