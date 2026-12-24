// 168: Local notifications
//
// UNUserNotificationCenter shows notifications your app schedules itself, with
// no server. First ask for permission (no Info.plist key is needed), then add
// a request: some content and a trigger. By default a notification that
// arrives while your app is in the foreground is not shown at all; the
// center's delegate decides, in willPresent. Schedule one, then press
// Command-Shift-H in the Simulator to go to the Home Screen and see it there.
//
// Run: ./run 168

import SwiftUI
import UserNotifications

// The delegate. Its methods are called off the main actor, so it holds no
// state and is safely Sendable. A real app sets it once, at launch.
final class ForegroundPresenter: NSObject, UNUserNotificationCenterDelegate, Sendable {
    static let shared = ForegroundPresenter()

    // Called when a notification arrives while the app is in front. Return
    // [] to stay quiet (the default), or ask for a banner and a sound.
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification) async -> UNNotificationPresentationOptions {
        print("arrived in the foreground: \(notification.request.content.title)")
        return [.banner, .sound]
    }

    // Called when the user taps the notification.
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse) async {
        print("tapped: \(response.notification.request.identifier)")
    }
}

public struct Lesson: View {
    public init() {}

    @State private var status = "checking..."
    @State private var showInForeground = true

    public var body: some View {
        Form {
            Section("1. Permission") {
                LabeledContent("Status", value: status)
                Button("Ask for Permission") {
                    Task {
                        // Shows the system alert once; later calls just answer.
                        let granted = (try? await UNUserNotificationCenter.current()
                            .requestAuthorization(options: [.alert, .sound, .badge])) ?? false
                        print("granted: \(granted)")
                        await refreshStatus()
                    }
                }
            }
            Section {
                Toggle("Show while the app is open", isOn: $showInForeground)
                Button("Notify Me in 5 Seconds") {
                    Task { await schedule() }
                }
            } header: {
                Text("2. Schedule")
            } footer: {
                Text("Then stay here, or press Command-Shift-H to see it on the Home Screen.")
            }
        }
        .task { await refreshStatus() }
        .onChange(of: showInForeground, initial: true) {
            // With no delegate, foreground notifications are silently dropped.
            UNUserNotificationCenter.current().delegate = showInForeground ? ForegroundPresenter.shared : nil
        }
    }

    func refreshStatus() async {
        let settings = await UNUserNotificationCenter.current().notificationSettings()
        status = switch settings.authorizationStatus {
        case .authorized: "allowed"
        case .denied: "denied (change it in Settings)"
        case .notDetermined: "not asked yet"
        default: "limited"
        }
        print("permission: \(status)")
    }

    func schedule() async {
        let content = UNMutableNotificationContent()
        content.title = "Time's up"
        content.body = "This was scheduled 5 seconds ago by lesson 168."
        content.sound = .default
        // Fire once, 5 seconds from now. A UNCalendarNotificationTrigger
        // fires at a date and time instead.
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 5, repeats: false)
        // Adding a request with the same identifier replaces the old one.
        let request = UNNotificationRequest(identifier: "lesson168", content: content, trigger: trigger)
        do {
            try await UNUserNotificationCenter.current().add(request)
            print("scheduled")
        } catch {
            print("could not schedule: \(error)")
        }
    }
}

// TRY IT: turn off "Show while the app is open", schedule one, and wait in
// the app: nothing appears. Then try it again from the Home Screen.
