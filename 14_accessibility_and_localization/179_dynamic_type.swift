// 179: Dynamic Type
//
// Users choose their text size in Settings, and text styles like .body follow
// it (lesson 010). Numbers you choose yourself, like an icon's size or a
// padding, don't: mark them @ScaledMetric to scale them with the text. At the
// five accessibility sizes, text is so big that rows laid out side by side no
// longer fit, so switch to a vertical layout. The picker here overrides the
// size for this screen; for the whole Simulator, run
// `xcrun simctl ui <device> content_size accessibility-large`.
//
// Run: ./run 179

import SwiftUI

struct ContactRow: View {
    let name: String
    let detail: String

    // 40 points at the default size, more or less as the text size changes,
    // in step with the .body style.
    @ScaledMetric(relativeTo: .body) private var avatarSize = 40.0
    @Environment(\.dynamicTypeSize) private var typeSize

    var body: some View {
        // AnyLayout switches between layouts without losing the views' state.
        let layout = typeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 8))
            : AnyLayout(HStackLayout(spacing: 12))
        layout {
            Image(systemName: "person.crop.circle.fill")
                .resizable()
                .frame(width: avatarSize, height: avatarSize)
                .foregroundStyle(.tint)
            VStack(alignment: .leading) {
                Text(name).font(.headline)
                Text(detail).font(.subheadline).foregroundStyle(.secondary)
            }
        }
    }
}

public struct Lesson: View {
    public init() {}

    @State private var size = DynamicTypeSize.large // the default size
    private let sizes = DynamicTypeSize.allCases

    public var body: some View {
        VStack(spacing: 0) {
            List {
                ContactRow(name: "Grace Hopper", detail: "Rear admiral, compiler pioneer")
                ContactRow(name: "Alan Turing", detail: "Mathematician")
                ContactRow(name: "Ada Lovelace", detail: "First programmer")
            }
            // Override the size for everything inside.
            .dynamicTypeSize(size)

            VStack(alignment: .leading) {
                Text("Size: \(String(describing: size))\(size.isAccessibilitySize ? " (accessibility)" : "")")
                    .font(.footnote.monospaced())
                Slider(
                    value: Binding(
                        get: { Double(sizes.firstIndex(of: size) ?? 0) },
                        set: { size = sizes[Int($0.rounded())] }
                    ),
                    in: 0...Double(sizes.count - 1),
                    step: 1
                )
            }
            .padding()
            .background(.bar)
            // Keep the controls readable whatever the size above.
            .dynamicTypeSize(...DynamicTypeSize.xxxLarge)
        }
        .onChange(of: size) { print("type size: \(size)") }
    }
}

// TRY IT: give ContactRow a padding of @ScaledMetric var spacing = 8 and
// watch it grow with the text.
