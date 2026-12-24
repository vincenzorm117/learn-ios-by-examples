// 080: Full-screen covers
//
// .fullScreenCover works like .sheet, but the new screen covers everything
// and can't be swiped away. Use it for something the user must finish or
// close on purpose: onboarding, a camera, a media player. Because there is no
// swipe, always give it a way out that calls dismiss. The host app uses one
// to show each lesson when you pick it from the list.
//
// Run: ./run 80

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var showingWelcome = false
    @State private var timesSeen = 0

    public var body: some View {
        VStack(spacing: 20) {
            Text("Welcome screen seen \(timesSeen) times")
            Button("Show welcome") { showingWelcome = true }
                .buttonStyle(.borderedProminent)
        }
        .fullScreenCover(isPresented: $showingWelcome, onDismiss: {
            // Runs after the cover has gone away, however it was closed.
            timesSeen += 1
        }) {
            WelcomeScreen()
        }
    }
}

struct WelcomeScreen: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            // The cover fills the screen, so give it a background of its own.
            LinearGradient(colors: [.indigo, .purple], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack(spacing: 24) {
                Image(systemName: "hand.wave.fill")
                    .font(.system(size: 80))
                Text("Welcome!")
                    .font(.largeTitle.bold())
                Text("Swiping down does nothing here.")
                Button("Get started") { dismiss() }
                    .buttonStyle(.borderedProminent)
                    .tint(.white)
                    .foregroundStyle(.indigo)
            }
            .foregroundStyle(.white)
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: change .fullScreenCover to .sheet and compare. Which would you use
// for a login screen?
