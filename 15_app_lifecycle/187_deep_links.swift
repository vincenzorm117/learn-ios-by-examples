// 187: Deep links
//
// An app can claim a URL scheme, and then links like lessons://color/orange
// open it. The host app declares the scheme `lessons` in its Info.plist
// (CFBundleURLTypes). When such a link arrives, SwiftUI calls onOpenURL on
// the views in the scene. Turn the URL into a value of your own, a route,
// and act on that. With this lesson open, try these, then tap Open when
// iOS asks whether to open the link in Lessons:
//     xcrun simctl openurl <device> "lessons://color/orange"
//     xcrun simctl openurl <device> "lessons://search?q=swift"
//
// Run: ./run 187

import SwiftUI

// Everything a link can ask for. Parsing in one place keeps it testable.
enum Route: Equatable {
    case home
    case color(String)
    case search(String)

    // lessons://color/orange has host "color" and path "/orange".
    init?(url: URL) {
        guard url.scheme == "lessons",
              let components = URLComponents(url: url, resolvingAgainstBaseURL: false)
        else { return nil }
        let parts = url.pathComponents.filter { $0 != "/" }
        switch components.host {
        case nil, "", "home":
            self = .home
        case "color":
            guard let name = parts.first else { return nil }
            self = .color(name)
        case "search":
            let query = components.queryItems?.first { $0.name == "q" }?.value ?? ""
            self = .search(query)
        default:
            return nil
        }
    }
}

public struct Lesson: View {
    public init() {}

    @State private var lastURL: URL?
    @State private var route = Route.home

    public var body: some View {
        VStack(spacing: 16) {
            switch route {
            case .home:
                Image(systemName: "link").font(.system(size: 60))
                Text("Waiting for a link").font(.title2)
            case .color(let name):
                RoundedRectangle(cornerRadius: 20)
                    .fill(color(named: name))
                    .frame(width: 160, height: 160)
                Text("Color: \(name)").font(.title2)
            case .search(let query):
                Image(systemName: "magnifyingglass").font(.system(size: 60))
                Text("Searching for \"\(query)\"").font(.title2)
            }
            Text(lastURL?.absoluteString ?? "xcrun simctl openurl <device> \"lessons://color/orange\"")
                .font(.footnote.monospaced())
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        // Called for each URL the scene is asked to open.
        .onOpenURL { url in
            lastURL = url
            if let newRoute = Route(url: url) {
                route = newRoute
                print("opened \(url) -> \(newRoute)")
            } else {
                print("not a link we understand: \(url)")
            }
        }
    }

    func color(named name: String) -> Color {
        switch name {
        case "red": .red
        case "orange": .orange
        case "green": .green
        case "blue": .blue
        default: .gray
        }
    }
}

// A URL scheme is easy, but any app can claim any scheme, and the link means
// nothing on a device without your app. Universal links (lesson 188) fix both.
// In UIKit, the scene delegate's scene(_:openURLContexts:) gets these URLs.

// TRY IT: add a route lessons://count/5 that shows that many stars.
