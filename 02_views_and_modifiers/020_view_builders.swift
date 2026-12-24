// 020: @ViewBuilder
//
// A body can list several views, and use if and switch, without `return`.
// That works because `body` is a @ViewBuilder: a result builder that combines
// the views into one (learn-swift-by-examples covers result builders). Put
// @ViewBuilder on your own properties and functions to get the same, and on a
// closure parameter to write containers that take views, like VStack does.
//
// Run: ./run 20

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 20) {
            // Our own container, used just like a built-in one.
            Card(title: "Weather") {
                Image(systemName: "sun.max.fill")
                    .font(.largeTitle)
                    .foregroundStyle(.yellow)
                Text("Sunny, 24°")
            }
            Card(title: "Status") {
                status(done: true)
                status(done: false)
            }
            details
        }
        .padding()
        .onAppear {
            // The builder makes a type that records both branches.
            print(type(of: status(done: true)))
        }
    }

    // A function that returns different views from an if: @ViewBuilder
    // makes one type from both branches.
    @ViewBuilder
    private func status(done: Bool) -> some View {
        if done {
            Label("Done", systemImage: "checkmark.circle.fill")
                .foregroundStyle(.green)
        } else {
            Text("Still working...")
                .foregroundStyle(.secondary)
        }
    }

    // A property that lists several views.
    @ViewBuilder
    private var details: some View {
        Text("Two views,")
        Text("one property.")
    }
}

// A container takes a @ViewBuilder closure and keeps what it makes.
struct Card<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title.uppercased())
                .font(.caption.bold())
                .foregroundStyle(.secondary)
            content
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.background.secondary, in: .rect(cornerRadius: 14))
    }
}

// Without @ViewBuilder, a function with `some View` must return one type, and
// two branches that return different views are a mistake:
func plainStatus(done: Bool) -> some View {
    if done {
        return Text("Done")
    } else {
        // return Image(systemName: "hourglass") // ERROR: function declares an opaque return type 'some View', but the return statements in its body do not have matching underlying types
        return Text("Working")
    }
}

// TRY IT: give Card a second @ViewBuilder closure, `footer`, shown under a
// Divider.
