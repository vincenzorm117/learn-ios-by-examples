// 096: PhaseAnimator
//
// Some animations step through several states in turn: grow, then glow, then
// settle. PhaseAnimator takes a list of phases and moves through them one
// after another, animating each step. With no trigger it loops for as long as
// the view is on screen; with trigger: it runs through once each time the
// trigger value changes. The content closure draws the view for a phase.
//
// Run: ./run 96

import SwiftUI

// Each phase is a set of values for the view.
enum Pulse: CaseIterable {
    case rest, grow, glow

    var scale: Double {
        switch self {
        case .rest: 1
        case .grow: 1.3
        case .glow: 1.15
        }
    }
    var opacity: Double { self == .glow ? 0.5 : 1 }
}

public struct Lesson: View {
    public init() {}

    @State private var likes = 0

    public var body: some View {
        VStack(spacing: 60) {
            // 1. Loops forever: rest -> grow -> glow -> rest ...
            PhaseAnimator(Pulse.allCases) { phase in
                Image(systemName: "heart.fill")
                    .font(.system(size: 80))
                    .foregroundStyle(.red)
                    .scaleEffect(phase.scale)
                    .opacity(phase.opacity)
            } animation: { phase in
                // A different animation for moving into each phase.
                switch phase {
                case .rest: .easeOut(duration: 0.4)
                case .grow: .spring(duration: 0.3, bounce: 0.5)
                case .glow: .easeInOut(duration: 0.3)
                }
            }
            Text("This one loops.")
                .foregroundStyle(.secondary)

            // 2. Runs once each time `likes` changes. The modifier form.
            Button {
                likes += 1
            } label: {
                Label("Like (\(likes))", systemImage: "hand.thumbsup.fill")
                    .font(.title2)
            }
            .buttonStyle(.borderedProminent)
            .phaseAnimator([false, true], trigger: likes) { content, lifted in
                content
                    .offset(y: lifted ? -20 : 0)
                    .rotationEffect(.degrees(lifted ? -8 : 0))
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a fourth case to Pulse that turns the heart sideways with
// .rotationEffect.
