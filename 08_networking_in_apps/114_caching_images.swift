// 114: Caching images in an actor
//
// Scroll a list of pictures up and down and AsyncImage downloads them again.
// A small cache fixes that: a dictionary from URL to image. Many rows ask for
// images at once, from different tasks, so the cache is an actor, which lets
// in one caller at a time. It also remembers downloads in flight, so two rows
// wanting the same picture share one download.
//
// Run: ./run 114

import SwiftUI
import UIKit

actor ImageCache {
    private var images: [URL: UIImage] = [:]
    private var inFlight: [URL: Task<UIImage, Error>] = [:]
    private(set) var hits = 0
    private(set) var downloads = 0

    func image(for url: URL) async throws -> UIImage {
        if let image = images[url] {
            hits += 1
            return image // already here: no waiting at all
        }
        if let task = inFlight[url] {
            return try await task.value // someone else is fetching it: wait for theirs
        }
        downloads += 1
        let task = Task { try await download(url) }
        inFlight[url] = task
        // While this awaits, the actor serves other callers. That is why the
        // in-flight table is needed at all.
        defer { inFlight[url] = nil }
        let image = try await task.value
        images[url] = image
        return image
    }

    func clear() {
        images.removeAll()
    }
}

// A pretend download, so the lesson works offline: it waits, then draws a
// coloured tile. A real one would be:
//     let (data, _) = try await URLSession.shared.data(from: url)
//     guard let image = UIImage(data: data) else { throw URLError(.cannotDecodeContentData) }
func download(_ url: URL) async throws -> UIImage {
    try await Task.sleep(for: .seconds(1))
    let number = Int(url.lastPathComponent) ?? 0
    let color = UIColor(hue: CGFloat(number % 12) / 12, saturation: 0.6, brightness: 0.9, alpha: 1)
    return UIGraphicsImageRenderer(size: CGSize(width: 80, height: 80)).image { context in
        color.setFill()
        context.fill(CGRect(x: 0, y: 0, width: 80, height: 80))
    }
}

// One cache shared by the whole app. An actor is Sendable, so a global let
// of it is safe.
let sharedCache = ImageCache()

struct CachedImage: View {
    let url: URL
    @State private var image: UIImage?

    var body: some View {
        ZStack {
            if let image {
                Image(uiImage: image).resizable()
            } else {
                ProgressView()
            }
        }
        .frame(width: 44, height: 44)
        .clipShape(.rect(cornerRadius: 8))
        // Each row asks the cache. Calls into an actor need await.
        .task(id: url) { image = try? await sharedCache.image(for: url) }
    }
}

public struct Lesson: View {
    public init() {}

    @State private var stats = "Scroll down and back up."
    // 40 rows but only 12 different pictures, so pictures repeat.
    let rows = (0..<40).map { URL(string: "https://example.com/tiles/\($0 % 12)")! }

    public var body: some View {
        NavigationStack {
            List(rows.indices, id: \.self) { index in
                HStack {
                    CachedImage(url: rows[index])
                    Text("Row \(index + 1), tile \(rows[index].lastPathComponent)")
                }
            }
            .navigationTitle("Tiles")
            .safeAreaInset(edge: .bottom) {
                HStack {
                    Text(stats).font(.footnote.monospacedDigit())
                    Spacer()
                    Button("Stats") { Task { await showStats() } }
                    Button("Clear") { Task { await sharedCache.clear() } }
                }
                .buttonStyle(.bordered)
                .padding()
                .background(.bar)
            }
        }
        .task {
            try? await Task.sleep(for: .seconds(2))
            await showStats()
        }
    }

    func showStats() async {
        // Reading an actor's property from outside needs await too.
        let hits = await sharedCache.hits
        // let misses = sharedCache.downloads // ERROR: actor-isolated property 'downloads' cannot be accessed from outside of the actor
        let downloads = await sharedCache.downloads
        stats = "downloads: \(downloads)  hits: \(hits)"
        print(stats)
    }
}

// For real apps, NSCache is a thread-safe cache that empties itself when
// memory runs low, and URLCache caches whole HTTP responses on disk.

#Preview {
    Lesson()
}

// TRY IT: remove the in-flight table (always download when the image is not
// in `images`). How many downloads does the first screen start now?
