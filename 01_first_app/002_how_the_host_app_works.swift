// 002: How the host app works
//
// A SwiftUI app starts at a type marked @main that conforms to `App`. Its
// body is made of scenes, and `WindowGroup` is the scene for the app's
// windows. This course's App is in App/LessonsHost/LessonsHostApp.swift. The
// lessons are views inside its window. This screen shows facts about the
// running app, read live.
//
// Run: ./run 2

import SwiftUI
import UIKit

// The host app, cut down to its shape:
//
//     @main                           // the program starts here
//     struct LessonsHostApp: App {
//         var body: some Scene {
//             WindowGroup {           // a window (an iPad can open several)
//                 RootView()          // the first view in each window
//             }
//         }
//     }
//
// There is no main() to write: @main makes one that creates the App and hands
// it to the system. The App describes scenes, a scene shows views, and views
// are where everything in this course happens. In UIKit the same jobs belong
// to an app delegate, a scene delegate and a root view controller.
//
// `./run 2` launches the app with the arguments `-lesson 2`. An argument pair
// of the form `-name value` is added to UserDefaults for that launch, so
// RootView reads it with `@AppStorage("lesson")` and opens this lesson.

public struct Lesson: View {
    public init() {}

    // Everything after the program's own path.
    private var arguments: String {
        ProcessInfo.processInfo.arguments.dropFirst().joined(separator: " ")
    }

    public var body: some View {
        List {
            Section("Launch") {
                LabeledContent("Arguments", value: arguments)
                // The same value, read back the way RootView reads it.
                LabeledContent("UserDefaults \"lesson\"",
                               value: "\(UserDefaults.standard.integer(forKey: "lesson"))")
            }
            Section("This app") {
                LabeledContent("Bundle ID", value: Bundle.main.bundleIdentifier ?? "none")
                LabeledContent("Executable", value: Bundle.main.executableURL?.lastPathComponent ?? "none")
                LabeledContent("Process ID", value: "\(ProcessInfo.processInfo.processIdentifier)")
            }
            Section("Scenes") {
                // UIKit still runs underneath: each SwiftUI window is a UIWindowScene.
                LabeledContent("Connected scenes", value: "\(UIApplication.shared.connectedScenes.count)")
                LabeledContent("Scene type", value: sceneType)
            }
        }
        .onAppear {
            print("arguments:", ProcessInfo.processInfo.arguments.dropFirst())
            print("lesson from UserDefaults:", UserDefaults.standard.integer(forKey: "lesson"))
        }
    }

    private var sceneType: String {
        guard let scene = UIApplication.shared.connectedScenes.first else { return "none" }
        return String(describing: type(of: scene))
    }
}

// TRY IT: run `./run` with no number. RootView finds no lesson 0, so it shows
// the list instead. Then read RootView in LessonsHostApp.swift to see how.
