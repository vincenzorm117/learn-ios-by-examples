// 170: ShareLink
//
// ShareLink opens the share sheet for anything Transferable: a String, a URL,
// an Image, or a type of your own. SharePreview gives the sheet a title and
// a picture to show. In UIKit the same sheet is UIActivityViewController. The
// Simulator's share sheet offers fewer apps than a phone, but Copy, Save to
// Files and Reminders work.
//
// Run: ./run 170

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var note = "SwiftUI makes sharing a one-liner."

    // A picture made from a view with ImageRenderer, so there's something
    // real to share. @MainActor because rendering uses the UI.
    @MainActor var badge: Image {
        let view = Label("Lesson 170", systemImage: "square.and.arrow.up")
            .font(.largeTitle.bold())
            .padding(30)
            .background(.orange.gradient, in: .rect(cornerRadius: 24))
            .foregroundStyle(.white)
        let renderer = ImageRenderer(content: view)
        renderer.scale = 3
        return Image(uiImage: renderer.uiImage ?? UIImage())
    }

    public var body: some View {
        let url = URL(string: "https://developer.apple.com/documentation/swiftui/sharelink")!
        let picture = badge
        Form {
            Section("Text") {
                TextField("Note", text: $note, axis: .vertical)
                ShareLink(item: note)
            }
            Section("A link") {
                // With a subject and message for apps that use them, like Mail.
                ShareLink(item: url, subject: Text("ShareLink"), message: Text("Worth a read")) {
                    Label("Share the Documentation", systemImage: "link")
                }
            }
            Section("An image") {
                picture
                    .resizable()
                    .scaledToFit()
                    .frame(height: 100)
                ShareLink(
                    item: picture,
                    preview: SharePreview("Lesson 170 badge", image: picture)
                ) {
                    Label("Share the Image", systemImage: "photo")
                }
            }
        }
    }
}

// TRY IT: share several items at once with ShareLink(items: ["a", "b"]).
