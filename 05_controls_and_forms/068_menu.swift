// 068: Menu
//
// A Menu is a button that opens a list of actions. Inside it go Buttons,
// Dividers, nested Menus for submenus, and even Pickers and Toggles, which
// show a checkmark. `primaryAction:` makes a tap run an action while a long
// press opens the menu. `.contextMenu` attaches a menu to any view, opened by
// a long press. UIKit builds the same thing from UIMenu and UIAction.
//
// Run: ./run 68

import SwiftUI

public struct Lesson: View {
    @State private var sortOrder = "Name"
    @State private var showHidden = false
    @State private var log = "Tap a menu"
    @State private var noteColor = Color.yellow

    public init() {}

    public var body: some View {
        VStack(spacing: 32) {
            // A menu with a label, sections, a submenu, a picker and a toggle.
            Menu("Options", systemImage: "ellipsis.circle") {
                Button("New folder", systemImage: "folder.badge.plus") { record("new folder") }
                Button("Duplicate", systemImage: "plus.square.on.square") { record("duplicate") }
                Divider()
                Menu("Share", systemImage: "square.and.arrow.up") {
                    Button("Mail") { record("share by mail") }
                    Button("Messages") { record("share by messages") }
                }
                Picker("Sort by", selection: $sortOrder) {
                    ForEach(["Name", "Date", "Size"], id: \.self) { Text($0) }
                }
                Toggle("Show hidden files", isOn: $showHidden)
                Divider()
                Button("Delete", systemImage: "trash", role: .destructive) { record("delete") }
            }
            .buttonStyle(.bordered)

            // Tap to add; long press for the choices.
            Menu("Add", systemImage: "plus") {
                Button("Add photo") { record("add photo") }
                Button("Add file") { record("add file") }
            } primaryAction: {
                record("add (the main action)")
            }
            .buttonStyle(.borderedProminent)

            // A context menu on any view: long press the note.
            Text("Long press this note")
                .padding(30)
                .background(noteColor, in: .rect(cornerRadius: 8))
                .contextMenu {
                    Button("Yellow") { noteColor = .yellow }
                    Button("Mint") { noteColor = .mint }
                    Button("Pink") { noteColor = .pink }
                }

            VStack {
                Text(log)
                Text("Sorted by \(sortOrder), hidden files \(showHidden ? "shown" : "hidden")")
            }
            .foregroundStyle(.secondary)
        }
        .padding()
    }

    private func record(_ action: String) {
        log = "Chose: \(action)"
        print(log)
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a "Recent" submenu built with ForEach from an array of file
// names, each button recording its own name.
