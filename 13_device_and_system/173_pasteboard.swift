// 173: The pasteboard
//
// UIPasteboard.general is the clipboard that every app shares. Writing to it
// is quiet, but reading what another app copied shows the user an "Allow
// Paste" alert, so read only when the user asks. You can ask whether there is
// text (hasStrings) without the alert. PasteButton is a system button that
// pastes without any alert, because the tap itself is the permission.
//
// Run: ./run 173

import SwiftUI
import UIKit

public struct Lesson: View {
    public init() {}

    @State private var text = "Copied from lesson 173"
    @State private var pasted = ""
    @State private var hasText = false

    public var body: some View {
        Form {
            Section("Copy") {
                TextField("Text to copy", text: $text)
                Button("Copy", systemImage: "doc.on.doc") {
                    UIPasteboard.general.string = text
                    print("copied: \(text)")
                }
            }
            Section("Paste") {
                LabeledContent("Has text", value: hasText ? "yes" : "no")
                // A system button: no alert, and the user always knows what
                // happens. Its payload type says what it accepts.
                PasteButton(payloadType: String.self) { strings in
                    pasted = strings.first ?? ""
                    print("PasteButton gave: \(pasted)")
                }
                // Reading .string yourself may show the "Allow Paste" alert
                // when another app put the text there.
                Button("Read UIPasteboard.general.string") {
                    pasted = UIPasteboard.general.string ?? "(nothing)"
                }
                Text(pasted.isEmpty ? "Nothing pasted yet" : pasted)
                    .foregroundStyle(pasted.isEmpty ? .secondary : .primary)
            }
            Section("Clear") {
                Button("Empty the Pasteboard", role: .destructive) {
                    UIPasteboard.general.items = []
                }
            }
        }
        // The pasteboard posts a notification whenever it changes.
        .onReceive(NotificationCenter.default.publisher(for: UIPasteboard.changedNotification)) { _ in
            hasText = UIPasteboard.general.hasStrings
        }
        .onAppear { hasText = UIPasteboard.general.hasStrings }
    }
}

// SwiftUI also offers .copyable and .pasteDestination for your own
// Transferable types, and the Edit menu on iPad and Mac uses them.

// TRY IT: copy a URL with UIPasteboard.general.url and paste it in Safari in
// the Simulator.
