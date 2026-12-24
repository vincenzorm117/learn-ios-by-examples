// 192: App Intents
//
// An App Intent is an action your app offers to the system: Shortcuts, Siri,
// Spotlight, the Action button, and buttons in widgets. It's a struct with a
// title, parameters, and a perform() method. Your app can run the same
// intent from its own buttons, so the logic lives in one place. To appear in
// Shortcuts by itself, with phrases for Siri, an app lists its intents in an
// AppShortcutsProvider, which must be in the app target, not a module like
// this one.
//
// Run: ./run 192

import AppIntents
import SwiftUI

// The data the intent changes. Shared, so the intent and the view agree.
@MainActor @Observable
final class CoffeeLog {
    static let shared = CoffeeLog()
    var cups = 0
}

struct AddCoffeeIntent: AppIntent {
    // The system shows these in Shortcuts. Make static properties lets (see
    // the ERROR line below the struct).
    static let title: LocalizedStringResource = "Add Coffee"
    static let description = IntentDescription("Adds cups to today's coffee count.")

    // A parameter: Shortcuts shows it as a field, and Siri can ask for it.
    @Parameter(title: "Cups", default: 1, inclusiveRange: (1, 5))
    var cups: Int

    // Runs on the main actor here, because it touches the log.
    @MainActor
    func perform() async throws -> some IntentResult & ReturnsValue<Int> & ProvidesDialog {
        CoffeeLog.shared.cups += cups
        let total = CoffeeLog.shared.cups
        print("AddCoffeeIntent: +\(cups), total \(total)")
        return .result(value: total, dialog: "That's \(total) today.")
    }
}

// A static var is global mutable state, which Swift 6 rejects:
// struct Broken { static var title: LocalizedStringResource = "Broken" } // ERROR: static property 'title' is not concurrency-safe because it is nonisolated global shared mutable state

public struct Lesson: View {
    public init() {}

    private let log = CoffeeLog.shared

    public var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "cup.and.saucer.fill")
                .font(.system(size: 70))
                .foregroundStyle(.brown)
            Text("\(log.cups) cups today")
                .font(.largeTitle.bold())
                .contentTransition(.numericText())

            // A button that runs an intent: the same code Shortcuts would run.
            Button(intent: AddCoffeeIntent()) {
                Label("Add One (Button with intent)", systemImage: "plus")
            }
            .buttonStyle(.borderedProminent)

            // Or create one, set its parameters and call perform() yourself.
            Button("Add Two (perform() by hand)") {
                Task {
                    // @Parameter stores its value in a box, so even a let
                    // intent can have its parameters set.
                    let intent = AddCoffeeIntent()
                    intent.cups = 2
                    do {
                        _ = try await intent.perform()
                    } catch {
                        print("the intent failed: \(error)")
                    }
                }
            }
            .buttonStyle(.bordered)
        }
        .padding()
        .animation(.default, value: log.cups)
    }
}

// In the app target (not here), so that Shortcuts and Siri find it:
//
//     struct CoffeeShortcuts: AppShortcutsProvider {
//         static var appShortcuts: [AppShortcut] {
//             AppShortcut(
//                 intent: AddCoffeeIntent(),
//                 phrases: ["Add coffee in \(.applicationName)"],
//                 shortTitle: "Add Coffee",
//                 systemImageName: "cup.and.saucer"
//             )
//         }
//     }
//
// Xcode reads intents from the app's code at build time. Intents in a
// package are found when the package declares an AppIntentsPackage and the
// app lists it in its own AppIntentsPackage's includedPackages.

// TRY IT: add an intent ResetCoffeeIntent that sets cups to 0, and a button
// for it.
