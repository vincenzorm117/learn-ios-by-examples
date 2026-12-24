// 012: Colors and styles
//
// foregroundStyle takes a ShapeStyle: a color, a gradient, or a hierarchical
// level such as .secondary that fades the current style. .tint is the app's
// accent color; controls use it, and .tint(...) changes it for a part of the
// screen. Prefer styles that adapt to light and dark over fixed colors.
//
// Run: ./run 12

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Hierarchical levels: the same color, less and less prominent.
            VStack(alignment: .leading) {
                Text("primary").foregroundStyle(.primary)
                Text("secondary").foregroundStyle(.secondary)
                Text("tertiary").foregroundStyle(.tertiary)
                Text("quaternary").foregroundStyle(.quaternary)
            }
            .font(.title3.bold())
            // Set the base style here; the levels inside are based on it.
            .foregroundStyle(.teal)

            // Making colors.
            HStack(spacing: 8) {
                swatch(.orange)
                swatch(Color(red: 0.2, green: 0.5, blue: 0.9))
                swatch(.purple.opacity(0.4))
                swatch(.blue.mix(with: .yellow, by: 0.5))
                swatch(Color(hue: 0.9, saturation: 0.7, brightness: 0.9))
            }

            // Gradients are styles too.
            HStack(spacing: 8) {
                RoundedRectangle(cornerRadius: 8).fill(.red.gradient)
                RoundedRectangle(cornerRadius: 8)
                    .fill(LinearGradient(colors: [.pink, .orange, .yellow], startPoint: .leading, endPoint: .trailing))
            }
            .frame(height: 50)
            Text("Gradient text")
                .font(.largeTitle.bold())
                .foregroundStyle(LinearGradient(colors: [.blue, .purple], startPoint: .leading, endPoint: .trailing))

            // tint: controls pick it up, and so does the .tint style.
            HStack {
                Button("Default tint") {}
                Button("Green tint") {}
                    .tint(.green)
                Image(systemName: "star.fill")
                    .foregroundStyle(.tint)
                    .tint(.orange)
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }

    private func swatch(_ color: Color) -> some View {
        RoundedRectangle(cornerRadius: 8)
            .fill(color)
            .frame(height: 50)
    }
}

// foregroundColor(_:) is the older modifier; foregroundStyle replaces it and
// accepts any style. UIKit has tintColor on every UIView, inherited downwards.

// TRY IT: give the VStack of levels .foregroundStyle(.red.gradient) instead
// of .teal.
