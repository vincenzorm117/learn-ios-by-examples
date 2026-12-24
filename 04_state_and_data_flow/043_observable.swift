// 043: @Observable: a model class SwiftUI watches
//
// When state grows past a few values, put it in a class marked `@Observable`.
// The macro makes every stored property report reads and changes. SwiftUI
// notes which properties each body reads, and runs that body again only when
// one of those changes. Hold the model in `@State` so it lives as long as the
// view does. Before iOS 26, UIKit needed notifications or delegates for
// this; lesson 162 shows UIKit's own observation tracking.
//
// Run: ./run 43

import SwiftUI

@Observable
final class Scoreboard {
    var home = 0
    var away = 0
    var lastEvent = "Kick-off"

    func goal(forHome: Bool) {
        if forHome { home += 1 } else { away += 1 }
        lastEvent = forHome ? "Goal for home" : "Goal for away"
    }
}

// Reads only `home`, so it updates only when `home` changes.
struct HomeScore: View {
    let board: Scoreboard // a plain reference: reading is enough to be watched

    var body: some View {
        let _ = print("HomeScore body ran")
        Text("\(board.home)")
            .font(.system(size: 64, weight: .bold).monospacedDigit())
    }
}

struct AwayScore: View {
    let board: Scoreboard

    var body: some View {
        let _ = print("AwayScore body ran")
        Text("\(board.away)")
            .font(.system(size: 64, weight: .bold).monospacedDigit())
    }
}

public struct Lesson: View {
    // @State keeps the same Scoreboard object for the life of this view.
    @State private var board = Scoreboard()

    public init() {}

    public var body: some View {
        VStack(spacing: 24) {
            HStack(spacing: 40) {
                VStack { Text("Home"); HomeScore(board: board) }
                Text("-").font(.largeTitle)
                VStack { Text("Away"); AwayScore(board: board) }
            }
            Text(board.lastEvent)
                .foregroundStyle(.secondary)

            HStack {
                Button("Home scores") { board.goal(forHome: true) }
                Button("Away scores") { board.goal(forHome: false) }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview {
    Lesson()
}

// TRY IT: tap "Home scores" and watch the terminal: AwayScore's body doesn't
// run. Then add a "Reset" method to Scoreboard and a button that calls it.
