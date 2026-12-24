// 186: The app delegate
//
// A SwiftUI app has no app delegate unless you ask for one. Some things still
// need it: setting up services at launch, registering for push
// notifications, or answering the system in ways SwiftUI has no modifier for.
// @UIApplicationDelegateAdaptor gives the App an object of your own class as
// its delegate. This lesson can't change the host app, so it shows the code
// the host would add, and the delegate class itself, which builds here.
//
// Run: ./run 186

import SwiftUI
import UIKit

// What App/LessonsHost/LessonsHostApp.swift would add:
//
//     @main
//     struct LessonsHostApp: App {
//         @UIApplicationDelegateAdaptor(LessonAppDelegate.self) var appDelegate
//
//         var body: some Scene {
//             WindowGroup { RootView() }
//         }
//     }
//
// SwiftUI creates the delegate once, before the first scene, and keeps it.
// If the class is @Observable, it's also put in the environment, so views can
// read it with @Environment(LessonAppDelegate.self).

@MainActor @Observable
final class LessonAppDelegate: NSObject, UIApplicationDelegate {
    var launchedAt: Date?
    var pushToken: String?

    // Runs at launch, before any view appears. (Only the App's init and
    // willFinishLaunchingWithOptions run earlier.)
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        launchedAt = .now
        // application.registerForRemoteNotifications() would ask for a push token.
        return true
    }

    // The answer to registerForRemoteNotifications: the token for your server.
    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        pushToken = deviceToken.map { String(format: "%02x", $0) }.joined()
    }

    func applicationDidReceiveMemoryWarning(_ application: UIApplication) {
        print("memory warning: empty the caches")
    }
}

public struct Lesson: View {
    public init() {}

    // Our own delegate, made by hand here to show that it works.
    @State private var demo = LessonAppDelegate()
    @State private var memoryWarnings = 0

    public var body: some View {
        // The real delegate is a class SwiftUI provides.
        let actual = UIApplication.shared.delegate.map { String(describing: type(of: $0)) } ?? "none"
        Form {
            Section("The running app") {
                LabeledContent("Its delegate", value: actual)
                LabeledContent("Memory warnings", value: "\(memoryWarnings)")
            }
            Section("Our delegate, called by hand") {
                LabeledContent("Launched at", value: demo.launchedAt?.formatted(date: .omitted, time: .standard) ?? "not yet")
                Button("Call didFinishLaunching") {
                    _ = demo.application(UIApplication.shared, didFinishLaunchingWithOptions: nil)
                }
            }
            Section {
                Text("Debug > Simulate Memory Warning in the Simulator sends a warning to the real delegate, and posts a notification any code can watch.")
                    .font(.callout)
                    .foregroundStyle(.secondary)
            }
        }
        .onAppear { print("the app's delegate: \(actual)") }
        .onReceive(NotificationCenter.default.publisher(for: UIApplication.didReceiveMemoryWarningNotification)) { _ in
            memoryWarnings += 1
            print("memory warning \(memoryWarnings)")
        }
    }
}

// Scenes have delegates too (UIWindowSceneDelegate). A UIKit app without
// SwiftUI uses an AppDelegate and a SceneDelegate, which creates the window
// and its root view controller. Most SwiftUI apps need neither.

// TRY IT: choose Debug > Simulate Memory Warning in the Simulator's menu.
