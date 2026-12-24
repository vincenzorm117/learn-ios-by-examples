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
        // Tell the system this work matters. The handler runs if the time runs
        // out first (about 30 seconds): stop quickly, then end the task.
        let id = UIApplication.shared.beginBackgroundTask(withName: "Counting") {
            print("out of time")
        }
        for _ in 1...20 {
            try? await Task.sleep(for: .seconds(1))
            counted += 1
            let state = UIApplication.shared.applicationState == .background ? "background" : "foreground"
            print("count \(counted), in the \(state)")
        }
        // Always end it, or the system may stop the app for good.
        UIApplication.shared.endBackgroundTask(id)
        running = false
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
