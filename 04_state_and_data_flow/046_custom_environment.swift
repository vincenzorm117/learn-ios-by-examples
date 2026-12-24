// 046: Custom environment values with @Entry
//
// You can add your own values to the environment. Extend EnvironmentValues
// and mark a property `@Entry` with a default; the macro writes the key for
// you. A parent sets it with `.environment(\.cardStyle, ...)`, and any view
// below reads it with `@Environment(\.cardStyle)`. It suits small settings
// that many views share, such as a theme.
//
// Run: ./run 46

import SwiftUI

struct CardStyle {
    var tint: Color
    var cornerRadius: Double
}

extension EnvironmentValues {
    // The default is used where no parent has set a value.
    @Entry var cardStyle = CardStyle(tint: .blue, cornerRadius: 12)
}

// An optional extra: a modifier with a friendlier name.
extension View {
    func cardStyle(_ style: CardStyle) -> some View {
        environment(\.cardStyle, style)
    }
}

// Several levels down, the card reads the style. Nothing in between passes it.
struct Card: View {
    let title: String
    @Environment(\.cardStyle) private var style

    var body: some View {
        Text(title)
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, minHeight: 60)
            .background(style.tint.gradient, in: .rect(cornerRadius: style.cornerRadius))
    }
}

struct CardRow: View {
    var body: some View {
        HStack {
            Card(title: "One")
            Card(title: "Two")
        }
    }
}

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 20) {
            Text("Default style").font(.caption)
            CardRow()

            Text("Set with .environment").font(.caption)
            CardRow()
                .environment(\.cardStyle, CardStyle(tint: .orange, cornerRadius: 30))

            Text("Set with the helper; the inner one wins").font(.caption)
            VStack {
                CardRow()
                Card(title: "Inner")
                    .cardStyle(CardStyle(tint: .purple, cornerRadius: 0))
            }
            .cardStyle(CardStyle(tint: .green, cornerRadius: 4))
        }
        .padding()
    }
}

#Preview {
    Lesson()
}

// TRY IT: add an @Entry for a `cardPadding: Double` and use it in Card.
