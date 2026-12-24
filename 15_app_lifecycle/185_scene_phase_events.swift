// 185: Scene phase events
//
// Lesson 054 read scenePhase. Here we log each change, to see the order. A
// scene goes active -> inactive -> background when you leave, and back
// through inactive to active when you return. Inactive is brief: the app
// switcher, a call, Control Center. UIKit posts its own notifications for
// the app as a whole at the same moments, logged here too. Press
// Command-Shift-H to go home, then tap the app's icon, and watch the terminal.
//
// Run: ./run 185

import SwiftUI
import UIKit

public struct Lesson: View {
    public init() {}

    @Environment(\.scenePhase) private var scenePhase
    @State private var events: [String] = []

    public var body: some View {
        NavigationStack {
            List(events.reversed(), id: \.self) { event in
                Text(event).font(.callout.monospaced())
            }
            .overlay {
                if events.isEmpty { ProgressView() }
            }
            .navigationTitle("Scene phase")
            .safeAreaInset(edge: .bottom) {
                Text("Press Command-Shift-H, then come back.")
                    .font(.footnote)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(.bar)
            }
        }
        .onChange(of: scenePhase, initial: true) { old, new in
            // With initial: true, it also runs once at the start, when old
            // and new are the same.
            log(old == new ? "scenePhase starts as \(name(new))" : "scenePhase: \(name(old)) -> \(name(new))")
            // The usual jobs for each phase:
            switch new {
            case .active: break        // resume timers, refresh data
            case .inactive: break      // pause games and video
            case .background: break    // save, release big resources
            @unknown default: break
            }
        }
        // UIKit's app-wide notifications, which the app delegate also gets.
        .onReceive(NotificationCenter.default.publisher(for: UIApplication.willResignActiveNotification)) { _ in
            log("UIKit: willResignActive")
        }
        .onReceive(NotificationCenter.default.publisher(for: UIApplication.didEnterBackgroundNotification)) { _ in
            log("UIKit: didEnterBackground")
        }
        .onReceive(NotificationCenter.default.publisher(for: UIApplication.willEnterForegroundNotification)) { _ in
            log("UIKit: willEnterForeground")
        }
        .onReceive(NotificationCenter.default.publisher(for: UIApplication.didBecomeActiveNotification)) { _ in
            log("UIKit: didBecomeActive")
        }
    }

    func log(_ text: String) {
        let time = Date.now.formatted(.dateTime.hour().minute().second())
        events.append("\(time)  \(text)")
        print(text)
    }

    func name(_ phase: ScenePhase) -> String {
        switch phase {
        case .active: "active"
        case .inactive: "inactive"
        case .background: "background"
        @unknown default: "unknown"
        }
    }
}

// A view reads its own scene's phase. In the App itself, `@Environment(\.scenePhase)`
// is the phase of all the app's scenes together: active if any scene is.
// With several windows on iPad, each window's views see their own phase.

// TRY IT: open the app switcher (Command-Shift-H twice) and look for the
// inactive phase without background.
