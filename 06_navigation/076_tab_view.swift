// 076: TabView
//
// A tab bar switches between a few top-level parts of an app, such as Home,
// Search and Settings. Each Tab has a title, a symbol and its content. Give
// TabView a selection binding to know, or change, which tab is showing. Each
// tab usually holds its own NavigationStack, so each keeps its own history.
// (UIKit's version is UITabBarController.)
//
// Run: ./run 76

import SwiftUI

enum AppTab: Hashable {
    case home, inbox, settings
}

public struct Lesson: View {
    public init() {}

    @State private var selection = AppTab.home
    @State private var unread = 3

    public var body: some View {
        TabView(selection: $selection) {
            Tab("Home", systemImage: "house", value: .home) {
                NavigationStack {
                    VStack(spacing: 20) {
                        Text("Pick a tab below, or jump in code:")
                        Button("Go to Inbox") {
                            // Changing the selection switches tabs.
                            selection = .inbox
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .navigationTitle("Home")
                }
            }
            Tab("Inbox", systemImage: "tray", value: .inbox) {
                NavigationStack {
                    List(0..<unread, id: \.self) { n in
                        Text("Message \(n + 1)")
                    }
                    .navigationTitle("Inbox")
                    .toolbar {
                        Button("Read all") { unread = 0 }
                    }
                }
            }
            // A badge shows a count on the tab bar; nil or 0 hides it.
            .badge(unread)

            Tab("Settings", systemImage: "gear", value: .settings) {
                NavigationStack {
                    Form {
                        Stepper("Unread: \(unread)", value: $unread, in: 0...20)
                    }
                    .navigationTitle("Settings")
                }
            }
        }
        .onChange(of: selection) {
            print("tab: \(selection)")
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: give each tab's NavigationStack a NavigationLink, push a screen in
// one tab, switch away and back. Is the pushed screen still there?
