// 171: Opening links
//
// Link is a view that opens a URL when tapped: web pages go to Safari, and
// other schemes go to their apps (tel:, mailto:, maps). The openURL value in
// the environment does the same from code, and tells you whether it worked.
// You can also replace that action for a part of the screen, to handle
// links yourself, including the ones in Markdown text. UIKit's version is
// UIApplication.shared.open(url).
//
// Run: ./run 171

import SwiftUI
import UIKit

public struct Lesson: View {
    public init() {}

    @Environment(\.openURL) private var openURL
    @State private var handled: [String] = []

    public var body: some View {
        Form {
            Section("Link") {
                Link("Swift.org", destination: URL(string: "https://www.swift.org")!)
                // Settings has its own URL, which opens this app's page.
                Link("This App's Settings", destination: URL(string: UIApplication.openSettingsURLString)!)
            }

            Section("openURL from code") {
                Button("Call a Number") {
                    // The Simulator has no Phone app, so this one fails.
                    openURL(URL(string: "tel:5550100")!) { accepted in
                        print("tel: accepted = \(accepted)")
                    }
                }
                Button("Open in Maps") {
                    openURL(URL(string: "maps://?q=Eiffel+Tower")!) { accepted in
                        print("maps: accepted = \(accepted)")
                    }
                }
            }

            Section {
                // Markdown links in Text use the environment's openURL too.
                Text("Read the [guide](https://example.com/guide) or [the FAQ](https://example.com/faq).")
                ForEach(handled, id: \.self) { Text($0).font(.caption.monospaced()) }
            } header: {
                Text("A custom openURL action")
            } footer: {
                Text("These links stay in the app: the action below handles them.")
            }
            // Replace the action for this section only. .handled means "done",
            // .systemAction means "open it as usual", and .discarded drops it.
            .environment(\.openURL, OpenURLAction { url in
                handled.append(url.absoluteString)
                print("handled in the app: \(url)")
                return .handled
            })
        }
    }
}

// TRY IT: return .systemAction(url) for the FAQ link only, so it opens in
// Safari while the guide stays in the app.
