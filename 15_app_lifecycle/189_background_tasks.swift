// 189: Background tasks
//
// Once in the background, an app is soon suspended: its code stops. There
// are two ways to keep working. To finish something already started, like a
// save or an upload, ask for a little extra time with beginBackgroundTask
// (this lesson does that). To run later, ask the system with BGTaskScheduler,
// which wakes the app when it suits the battery, maybe hours later. That
// part needs the app target's setup, so it's shown in comments.
//
// Run: ./run 189

import SwiftUI
import UIKit

public struct Lesson: View {
    public init() {}

    @State private var counted = 0
    @State private var running = false

    public var body: some View {
        Form {
            Section {
                Button(running ? "Counting..." : "Count to 20, Once a Second") {
                    Task { await countInTheBackground() }
                }
                .disabled(running)
                LabeledContent("Count", value: "\(counted)")
            } footer: {
                Text("Start it, then press Command-Shift-H. The terminal shows the count going on in the background.")
            }
            Section("Later, with BGTaskScheduler") {
                Text("An app refresh task: a few seconds to fetch new content.")
                Text("A processing task: minutes, often at night while charging.")
                Text("A continued processing task (iOS 26): a job the user started, with progress shown by the system.")
            }
            .font(.callout)
        }
    }

    func countInTheBackground() async {
        running = true
        // The counting runs in its own Task, so it can be stopped from outside.
        let counting = Task {
            for _ in 1...20 {
                try await Task.sleep(for: .seconds(1))
                counted += 1
                let state = UIApplication.shared.applicationState == .background ? "background" : "foreground"
                print("count \(counted), in the \(state)")
            }
        }
        // Tell the system this work matters. If the time runs out first (about
        // 30 seconds), the handler stops the work and ends the task.
        let time = BackgroundTime()
        time.begin("Counting") {
            print("out of time: stopping")
            counting.cancel()
        }
        _ = await counting.result
        // Always end it, finished or not, or the system may stop the app for good.
        time.end()
        running = false
    }
}

// The identifier has to be ended exactly once: by the expiration handler if
// time runs out, or by the normal path otherwise. A small class holds it so
// both places can see it.
@MainActor final class BackgroundTime {
    private var id = UIBackgroundTaskIdentifier.invalid

    func begin(_ name: String, onExpire: @escaping @MainActor @Sendable () -> Void) {
        id = UIApplication.shared.beginBackgroundTask(withName: name) { [self] in
            onExpire()
            end() // must happen before the handler returns
        }
    }

    func end() {
        guard id != .invalid else { return }
        UIApplication.shared.endBackgroundTask(id)
        id = .invalid
    }
}

// Scheduling work for later:
//
// 1. The app target: Signing & Capabilities > Background Modes > "Background
//    fetch" (UIBackgroundModes: fetch), and in Info.plist list the IDs:
//    BGTaskSchedulerPermittedIdentifiers = ["dev.lessons.refresh"]
//
// 2. In the App, handle the task. SwiftUI calls this when the system wakes
//    the app for it:
//
//    WindowGroup { RootView() }
//        .backgroundTask(.appRefresh("dev.lessons.refresh")) {
//            await refreshData()
//            await scheduleRefresh() // schedule the next one
//        }
//
// 3. Ask for it, for example when going to the background:
//
//    let request = BGAppRefreshTaskRequest(identifier: "dev.lessons.refresh")
//    request.earliestBeginDate = .now.addingTimeInterval(60 * 60)
//    try BGTaskScheduler.shared.submit(request)
//
// "Earliest" is the word: the system chooses when, based on how often the
// user opens the app. To try it, pause in the debugger and type:
// e -l objc -- (void)[[BGTaskScheduler sharedScheduler] _simulateLaunchForTaskWithIdentifier:@"dev.lessons.refresh"]

// TRY IT: change 20 to 60, go to the background, and see when "out of
// time" is printed.
