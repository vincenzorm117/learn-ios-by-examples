// 051: Preferences: passing values up the tree
//
// The environment sends values down. A preference sends them up: a child
// sets `.preference(key:value:)`, and an ancestor reads the combined result
// with `.onPreferenceChange`. The key's `reduce` decides how values from many
// children combine. Here each label reports its width, and the parent makes
// every label as wide as the widest one, so the fields line up.
//
// Run: ./run 51

import SwiftUI

struct MaxWidthKey: PreferenceKey {
    // The value when no child sets one. Make it a `let`: a `static var` is
    // global mutable state, which Swift 6 rejects, as in the line below.
    static let defaultValue: CGFloat = 0

    // Called to fold each further child's value into the running one.
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = max(value, nextValue())
    }
}

// struct BadKey { static var defaultValue: CGFloat = 0 } // ERROR: static property 'defaultValue' is not concurrency-safe because it is nonisolated global shared mutable state

struct LabeledRow: View {
    let label: String
    let labelWidth: CGFloat?
    @State private var text = ""

    var body: some View {
        HStack {
            Text(label)
                .fixedSize()
                // Measure the label and report its width upwards.
                .background(GeometryReader { proxy in
                    Color.clear.preference(key: MaxWidthKey.self, value: proxy.size.width)
                })
                .frame(width: labelWidth, alignment: .trailing)
            TextField(label, text: $text)
                .textFieldStyle(.roundedBorder)
        }
    }
}

public struct Lesson: View {
    @State private var labelWidth: CGFloat?

    public init() {}

    public var body: some View {
        VStack(spacing: 12) {
            LabeledRow(label: "Name", labelWidth: labelWidth)
            LabeledRow(label: "Email address", labelWidth: labelWidth)
            LabeledRow(label: "Phone", labelWidth: labelWidth)
            Text("Widest label: \(Int(labelWidth ?? 0)) points")
                .foregroundStyle(.secondary)
        }
        .padding()
        // The parent sees the reduced value: the widest label.
        .onPreferenceChange(MaxWidthKey.self) { width in
            print("widest label is \(width) points")
            labelWidth = width
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: change `reduce` to add the widths instead of taking the largest.
// What does the parent report now?
