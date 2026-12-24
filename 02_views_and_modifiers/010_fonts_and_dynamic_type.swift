// 010: Fonts and Dynamic Type
//
// iOS users choose their preferred text size in Settings, and good apps
// follow it. That is Dynamic Type. Text styles such as .body and .headline
// grow and shrink with the setting, so use them rather than fixed point sizes.
// For your own numbers, such as an icon's size, @ScaledMetric scales a value
// the same way.
//
// Run: ./run 10

import SwiftUI

public struct Lesson: View {
    public init() {}

    @Environment(\.dynamicTypeSize) private var typeSize
    // 24 points at the default size, more or less as the setting changes.
    @ScaledMetric(relativeTo: .body) private var iconSize = 24.0

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 8) {
                Text("Text styles").font(.largeTitle)
                Text("title").font(.title)
                Text("title2").font(.title2)
                Text("headline").font(.headline)
                Text("body").font(.body)
                Text("callout").font(.callout)
                Text("footnote").font(.footnote)
                Text("caption").font(.caption)

                Divider()

                // A style can be adjusted and still scale.
                Text("rounded, bold title").font(.title.bold()).fontDesign(.rounded)
                Text("serif body").font(.body).fontDesign(.serif)
                Text("monospaced 0123456789").font(.body.monospaced())
                // A fixed size ignores the setting: use it sparingly.
                Text("fixed 17 points").font(.system(size: 17))

                Divider()

                Label {
                    Text("Icon scales: \(Int(iconSize)) points")
                } icon: {
                    Image(systemName: "textformat.size")
                        .resizable()
                        .scaledToFit()
                        .frame(width: iconSize, height: iconSize)
                }
                Text("Current size: \(String(describing: typeSize))")
                    .foregroundStyle(.secondary)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .onAppear {
            print("dynamicTypeSize:", typeSize, " scaled icon:", iconSize)
        }
    }
}

// .dynamicTypeSize(...DynamicTypeSize.xxxLarge) caps the size for a view that
// truly cannot grow, such as a tab bar. UIKit uses
// UIFont.preferredFont(forTextStyle:) with adjustsFontForContentSizeCategory.

// TRY IT: make the text bigger with
// `xcrun simctl ui Lessons-J content_size extra-extra-extra-large`, run the
// lesson again, then go back with `content_size large`.
