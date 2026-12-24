// 188: Universal links
//
// A universal link is an ordinary https link, like
// https://example.com/recipes/42, that opens your app when it's installed
// and the website when it isn't. It needs both sides to agree: your site
// publishes a file that names your app, and your app lists the domain in its
// Associated Domains entitlement. That takes a real domain and a paid
// developer account, so there's no live demo here; the button below sends a
// sample link through the same code an app would run.
//
// Run: ./run 188

import SwiftUI

// 1. The website serves this JSON, with no redirects, at
//    https://example.com/.well-known/apple-app-site-association
//
//    {
//      "applinks": {
//        "details": [{
//          "appIDs": ["ABCDE12345.dev.learn-ios-by-examples.LessonsHost"],
//          "components": [
//            { "/": "/recipes/*", "comment": "Recipe pages open in the app" },
//            { "/": "/account/*", "exclude": true }
//          ]
//        }]
//      }
//    }
//
//    appIDs are your team ID and bundle ID. Apple's servers fetch the file
//    when the app is installed, and cache it.
//
// 2. The app target gets the Associated Domains capability, with the entry
//    applinks:example.com. That's an entitlement, not an Info.plist key.
//
// 3. The link arrives in onOpenURL, like a custom scheme (lesson 187), or as
//    an NSUserActivity of type NSUserActivityTypeBrowsingWeb:
//
//    .onContinueUserActivity(NSUserActivityTypeBrowsingWeb) { activity in
//        if let url = activity.webpageURL { handle(url) }
//    }

// The same kind of route parsing, for https links this time.
func recipeID(from url: URL) -> Int? {
    guard url.scheme == "https", url.host == "example.com" else { return nil }
    let parts = url.pathComponents.filter { $0 != "/" }
    guard parts.count == 2, parts[0] == "recipes" else { return nil }
    return Int(parts[1])
}

public struct Lesson: View {
    public init() {}

    @State private var link = "https://example.com/recipes/42"
    @State private var result = ""

    public var body: some View {
        Form {
            Section {
                TextField("Link", text: $link)
                    .keyboardType(.URL)
                    .textInputAutocapitalization(.never)
                Button("Handle as a Universal Link") { handle() }
                if !result.isEmpty { Text(result).bold() }
            } header: {
                Text("Try the routing code")
            } footer: {
                Text("Try /recipes/7, /account/settings or another domain.")
            }
            Section("Why universal links") {
                Text("Only your app can claim your domain, because your site must agree.")
                Text("Without the app, the same link opens your website.")
                Text("They work in Messages, Mail, Notes and Safari, from other websites.")
            }
            .font(.callout)
        }
        .onAppear { handle() }
        // A real universal link would arrive here.
        .onOpenURL { url in
            link = url.absoluteString
            handle()
        }
    }

    func handle() {
        if let url = URL(string: link), let id = recipeID(from: url) {
            result = "Open recipe \(id) in the app"
        } else {
            result = "Not ours: open it in Safari"
        }
        print("\(link) -> \(result)")
    }
}

// Typing a universal link into Safari's address bar opens the website, not
// the app: Apple treats that as the user choosing the web. Test with a link
// in Notes or Messages, or with `xcrun simctl openurl`.

// TRY IT: make recipeID also accept www.example.com.
