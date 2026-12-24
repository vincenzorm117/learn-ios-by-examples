// 107: AsyncImage: pictures from the web
//
// AsyncImage downloads an image from a URL and shows it when it arrives. The
// simplest form takes a placeholder. The phase form hands you an
// AsyncImagePhase (empty, success or failure), so you choose what each state
// looks like. With no connection, or a bad URL, you get the failure phase.
//
// Run: ./run 107

import SwiftUI

public struct Lesson: View {
    public init() {}

    // A real image service. The second URL is a page that does not exist:
    // the server answers 404 with a web page, not an image, so it fails.
    let photoURL = URL(string: "https://picsum.photos/id/1025/600/400")
    let brokenURL = URL(string: "https://example.com/missing.jpg")

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("1. With a placeholder").font(.headline)
                // The content closure gets an Image. Resizing must happen here,
                // because AsyncImage itself shows the image at its own size.
                AsyncImage(url: photoURL) { image in
                    image.resizable().scaledToFill()
                } placeholder: {
                    ProgressView()
                }
                .frame(height: 160)
                .frame(maxWidth: .infinity)
                .background(.quaternary)
                .clipShape(.rect(cornerRadius: 12))

                Text("2. Every phase").font(.headline)
                HStack(spacing: 12) {
                    PhasedImage(url: photoURL, caption: "picsum.photos")
                    PhasedImage(url: brokenURL, caption: "a missing file")
                }
            }
            .padding()
        }
    }
}

struct PhasedImage: View {
    let url: URL?
    let caption: String

    var body: some View {
        VStack {
            // A fixed-size box with the image laid over it: a scaledToFill
            // image can't then push the box wider than its half of the row.
            Color.clear.overlay {
                // A transaction animates the change from one phase to the next.
                AsyncImage(url: url, transaction: Transaction(animation: .easeIn)) { phase in
                    switch phase {
                    case .empty:
                        ProgressView() // still loading
                    case .success(let image):
                        image.resizable().scaledToFill()
                    case .failure(let error):
                        VStack(spacing: 6) {
                            Image(systemName: "wifi.exclamationmark")
                                .font(.largeTitle)
                            Text("Could not load").font(.caption)
                        }
                        .foregroundStyle(.secondary)
                        .onAppear { print("failed: \(error.localizedDescription)") }
                    @unknown default:
                        EmptyView() // new phases may be added in later iOS versions
                    }
                }
            }
            .frame(height: 140)
            .frame(maxWidth: .infinity)
            .background(.quaternary)
            .clipShape(.rect(cornerRadius: 12))
            Text(caption).font(.caption).foregroundStyle(.secondary)
        }
    }
}

// AsyncImage does not cache images between screens beyond what URLSession's
// own cache keeps, and it starts again when the view is recreated. Lesson 114
// builds a small cache of our own.

#Preview {
    Lesson()
}

// TRY IT: turn on Airplane Mode on your Mac (or unplug it) and run the lesson
// again. Which phase does the first image show now?
