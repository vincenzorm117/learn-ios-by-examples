// 014: Label
//
// A Label is a title with an icon. It is more than an HStack: it tells the
// system which part is which, so lists, menus, toolbars and buttons can show
// both, just the icon, or just the title, as fits. A label style picks the
// look, and you can write your own.
//
// Run: ./run 14

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Label("Favorites", systemImage: "star.fill")
                .font(.title)

            // The same label in three built-in styles.
            Label("Title and icon", systemImage: "bell")
                .labelStyle(.titleAndIcon)
            Label("Title only", systemImage: "bell")
                .labelStyle(.titleOnly)
            HStack {
                Label("Icon only", systemImage: "bell")
                    .labelStyle(.iconOnly)
                Text("(the icon only style)")
                    .foregroundStyle(.secondary)
            }

            // Any views can be the title and the icon.
            Label {
                Text("Ada Lovelace").bold()
            } icon: {
                Circle()
                    .fill(.purple)
                    .frame(width: 28, height: 28)
                    .overlay(Text("A").foregroundStyle(.white))
            }

            // A button with systemImage makes a Label for its label.
            Button("Share", systemImage: "square.and.arrow.up") {}
                .buttonStyle(.bordered)

            // Our own style: icon above title.
            HStack(spacing: 30) {
                Label("Home", systemImage: "house.fill")
                Label("Search", systemImage: "magnifyingglass")
                Label("Profile", systemImage: "person.crop.circle")
            }
            .labelStyle(StackedLabelStyle())
            .frame(maxWidth: .infinity)
        }
        .padding()
    }
}

// A LabelStyle gets the label's two parts and arranges them.
struct StackedLabelStyle: LabelStyle {
    func makeBody(configuration: Configuration) -> some View {
        VStack(spacing: 4) {
            configuration.icon
                .font(.title2)
            configuration.title
                .font(.caption)
        }
        .foregroundStyle(.tint)
    }
}

// TRY IT: give the Share button .labelStyle(.iconOnly). VoiceOver still reads
// "Share", because the title is still there.
