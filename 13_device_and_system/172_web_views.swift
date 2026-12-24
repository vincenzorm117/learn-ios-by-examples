// 172: Web views
//
// Since iOS 26, WebKit has a SwiftUI WebView. It shows a WebPage, an
// observable object you load pages into and read the title and progress
// from. Load an HTML string to show your own content offline. For "open
// this page for the user", SFSafariViewController is better: it's Safari's
// full browser, with its cookies and reader mode, inside your app. Before
// iOS 26 you would wrap UIKit's WKWebView in a representable (lesson 157).
//
// Run: ./run 172

import SafariServices
import SwiftUI
import WebKit

let html = """
<html><head><meta name="viewport" content="width=device-width">
<title>Hello from HTML</title>
<style>
  body { font: -apple-system-body; padding: 1em; color-scheme: light dark; }
  h1 { color: #e65c00; }
</style></head>
<body>
  <h1>Inline HTML</h1>
  <p>This page is a Swift string, so it works with no network.</p>
  <button onclick="this.textContent = 'Clicked at ' + new Date().toLocaleTimeString()">Click me</button>
</body></html>
"""

// SFSafariViewController is a UIKit view controller, so it needs a wrapper.
struct SafariView: UIViewControllerRepresentable {
    let url: URL
    func makeUIViewController(context: Context) -> SFSafariViewController {
        SFSafariViewController(url: url)
    }
    func updateUIViewController(_ controller: SFSafariViewController, context: Context) {}
}

public struct Lesson: View {
    public init() {}

    @State private var page = WebPage()
    @State private var showSafari = false

    public var body: some View {
        NavigationStack {
            WebView(page)
                .overlay(alignment: .top) {
                    if page.isLoading {
                        ProgressView(value: page.estimatedProgress)
                    }
                }
                // The page's <title>, which WebPage keeps up to date.
                .navigationTitle(page.title.isEmpty ? "Web View" : page.title)
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItemGroup(placement: .bottomBar) {
                        Button("HTML") { page.load(html: html) }
                        Button("swift.org") { page.load(URL(string: "https://www.swift.org")) }
                        Spacer()
                        Button("Safari", systemImage: "safari") { showSafari = true }
                    }
                }
                .sheet(isPresented: $showSafari) {
                    SafariView(url: URL(string: "https://www.swift.org")!)
                        .ignoresSafeArea()
                }
        }
        .onAppear {
            page.load(html: html)
            print("loaded inline HTML")
        }
    }
}

// The UIKit way, before iOS 26:
//
//     let webView = WKWebView()
//     webView.loadHTMLString(html, baseURL: nil)
//     webView.load(URLRequest(url: url))

// TRY IT: run JavaScript in the page with
// `try await page.callJavaScript("return document.title")` in a Task.
