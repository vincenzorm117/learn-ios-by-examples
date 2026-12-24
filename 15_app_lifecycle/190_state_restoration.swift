// 190: State restoration with SceneStorage
//
// iOS stops apps in the background to free memory, and the user should never
// notice: when they come back, the same tab, the same half-typed text.
// @SceneStorage saves a small value per scene, like @AppStorage (lesson 053)
// does per app, and gives it back when the system recreates that scene. If
// the user closes the app in the app switcher, it starts fresh, which is
// what they asked for. Keep only small UI state here, not your data.
//
// Run: ./run 190

import SwiftUI

public struct Lesson: View {
    public init() {}

    // Each scene (each window on iPad) has its own copy.
    @SceneStorage("lesson190.tab") private var tab = "draft"
    @SceneStorage("lesson190.draft") private var draft = ""
    @SceneStorage("lesson190.fontSize") private var fontSize = 17.0

    public var body: some View {
        TabView(selection: $tab) {
            Tab("Draft", systemImage: "square.and.pencil", value: "draft") {
                NavigationStack {
                    TextEditor(text: $draft)
                        .font(.system(size: fontSize))
                        .padding()
                        .overlay(alignment: .topLeading) {
                            if draft.isEmpty {
                                Text("Type something, go home, and stop the app from Xcode. It comes back.")
                                    .foregroundStyle(.secondary)
                                    .padding(24)
                                    .allowsHitTesting(false)
                            }
                        }
                        .navigationTitle("Draft")
                }
            }
            Tab("Settings", systemImage: "gear", value: "settings") {
                Form {
                    Stepper("Text size \(Int(fontSize))", value: $fontSize, in: 12...32)
                    LabeledContent("Characters", value: "\(draft.count)")
                }
            }
        }
        .onAppear {
            print("restored tab \"\(tab)\", draft of \(draft.count) characters, size \(Int(fontSize))")
        }
    }
}

// How to see a restore: type, press Command-Shift-H (the scene saves its
// state as it goes to the background), then stop the app with Xcode's stop
// button or `xcrun simctl terminate <device> dev.learn-ios-by-examples.LessonsHost`,
// and run it again. Swiping it away in the app switcher discards the state.
//
// SceneStorage takes only simple types: Bool, Int, Double, String, URL,
// Data, and RawRepresentable enums of Int or String. Encode anything else to
// Data, or store an ID and look the rest up.

// TRY IT: make the tab an enum Page: String and store that instead.
