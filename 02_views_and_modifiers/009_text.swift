// 009: Text
//
// Text shows read-only text. A string literal passed to Text is a
// LocalizedStringKey: it can be translated (lesson 182) and it understands a
// little Markdown. A String variable is shown as it is. Text wraps onto as
// many lines as it needs, unless you limit it, and it can format numbers and
// dates for you.
//
// Run: ./run 9

import SwiftUI

public struct Lesson: View {
    public init() {}

    private let fromServer = "**not bold**, because this is a String"
    private let price = 1234.5

    public var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Hello, Text")
                .font(.largeTitle.bold())

            // Markdown in a literal: bold, italic, code and a link.
            Text("Markdown: **bold**, *italic*, `code` and [a link](https://swift.org)")

            // A String variable is not a key, so its stars are shown as they are.
            Text(fromServer)
            // verbatim: also shown as it is, even for a literal.
            Text(verbatim: "**verbatim** literal")

            // One Text inside another keeps each part's own style.
            Text("Interpolated \(Text("red").foregroundStyle(.red)) and \(Text("bold").bold()) parts")

            // Formatting: the user's locale decides commas, currency and order.
            Text(price, format: .currency(code: "EUR"))
            Text(Date.now, format: .dateTime.weekday(.wide).day().month(.wide))

            // A long text wraps; lineLimit cuts it short with "...".
            Text(String(repeating: "This sentence repeats. ", count: 8))
                .lineLimit(2)
                .truncationMode(.tail)

            Text("Centered text\nover two lines")
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
        }
        .padding()
    }
}

// In UIKit this is a UILabel, with numberOfLines = 0 to allow wrapping and an
// NSAttributedString for mixed styles (lesson 135).

// TRY IT: show `fromServer` with its Markdown rendered by wrapping it as
// Text(LocalizedStringKey(fromServer)).
