// 077: Tabs and sidebars
//
// On iPad, a long list of tabs fits better in a sidebar. With
// .tabViewStyle(.sidebarAdaptable) the same TabView shows a tab bar that can
// turn into a sidebar on iPad, and stays a plain tab bar on iPhone. TabSection
// groups tabs under a heading in the sidebar. A Tab with role .search is
// placed apart from the others, as the system's search tab.
//
// Run: ./run 77

import SwiftUI

enum Place: Hashable {
    case listenNow, browse, search
    case playlist(String)
}

public struct Lesson: View {
    public init() {}

    @State private var selection = Place.listenNow
    let playlists = ["Morning", "Focus", "Running"]

    public var body: some View {
        TabView(selection: $selection) {
            Tab("Listen Now", systemImage: "play.circle", value: Place.listenNow) {
                PlaceScreen(title: "Listen Now", note: "On iPhone there is no sidebar: every tab, including each playlist, goes in the tab bar, and the ones that don't fit go under More. Run on an iPad to see the sidebar.")
            }
            Tab("Browse", systemImage: "square.grid.2x2", value: Place.browse) {
                PlaceScreen(title: "Browse", note: "A plain tab.")
            }
            // The search tab sits on its own, at the trailing end of the bar.
            Tab(value: Place.search, role: .search) {
                PlaceScreen(title: "Search", note: "Pair this with .searchable (lesson 089).")
            }
            // A section's tabs appear under a heading in the iPad sidebar.
            // On iPhone they join the tab bar, and any that don't fit
            // move to a More tab.
            TabSection("Playlists") {
                ForEach(playlists, id: \.self) { name in
                    Tab(name, systemImage: "music.note.list", value: Place.playlist(name)) {
                        PlaceScreen(title: name, note: "One tab for each playlist.")
                    }
                }
            }
        }
        // Without this the iPad shows a tab bar only.
        .tabViewStyle(.sidebarAdaptable)
        .onAppear { print("starting on \(selection)") }
    }
}

struct PlaceScreen: View {
    let title: String
    let note: String

    var body: some View {
        NavigationStack {
            Text(note)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
                .padding()
                .navigationTitle(title)
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: run on an iPad: LESSON_DEVICE="iPad Air 11-inch (M3)" ./run 77
// (xcrun simctl list devices shows the names you have). Tap the sidebar button.
