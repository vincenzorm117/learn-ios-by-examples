// 054: scenePhase: active, inactive and background
//
// A scene (a window of your app) is `.active` when it is on screen and in use,
// `.inactive` when it is visible but not taking input (the app switcher, a
// call banner), and `.background` when the user has left. Read it from the
// environment with `@Environment(\.scenePhase)` and react with onChange, for
// example to save work when the app goes to the background.
//
// Run: ./run 54

import SwiftUI

// The host app could do the same at the top level (see
// App/LessonsHost/LessonsHostApp.swift), where it describes the whole app:
//
//     @main
//     struct LessonsHostApp: App {
//         @Environment(\.scenePhase) private var scenePhase
//         var body: some Scene {
//             WindowGroup { RootView() }
//                 .onChange(of: scenePhase) { print("app is now \(scenePhase)") }
//         }
//     }

public struct Lesson: View {
    // Read in a view, it is the phase of the scene this view is in.
    @Environment(\.scenePhase) private var scenePhase
    @State private var events: [String] = []

    public init() {}

    public var body: some View {
        VStack(spacing: 20) {
            Image(systemName: icon)
                .font(.system(size: 70))
                .frame(height: 90)
            Text("Now: \(name(of: scenePhase))")
                .font(.title)
            Text("Press Shift-Command-H for the Home Screen, then come back. Or open the app switcher.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)

            List(events.indices.reversed(), id: \.self) { index in
                Text(events[index]).monospaced()
            }
            .listStyle(.plain)
        }
        .padding()
        .onChange(of: scenePhase, initial: true) { oldPhase, newPhase in
            // With initial: true the first call has old and new the same.
            let line = oldPhase == newPhase
                ? "started as \(name(of: newPhase))"
                : "\(name(of: oldPhase)) -> \(name(of: newPhase))"
            print(line)
            events.append(line)
            if newPhase == .background {
                print("a good moment to save")
            }
        }
    }

    private var icon: String {
        switch scenePhase {
        case .active: "sun.max.fill"
        case .inactive: "moon.haze.fill"
        default: "moon.zzz.fill"
        }
    }

    // ScenePhase is an enum that may gain cases, so cover the unknown ones.
    private func name(of phase: ScenePhase) -> String {
        switch phase {
        case .active: "active"
        case .inactive: "inactive"
        case .background: "background"
        @unknown default: "unknown"
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: count how many times the app came back to active, and keep the
// count with @AppStorage (lesson 053).
