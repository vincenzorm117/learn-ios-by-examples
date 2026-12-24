// 004: Modifiers
//
// A modifier such as .padding() or .background() does not change the view it
// is called on. Views are values, so it returns a new view that wraps the old
// one. That is why order matters: each modifier works on everything before
// it. Here the same two modifiers, in two orders, give two different results.
//
// Run: ./run 4

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 32) {
            // Padding first, then the background fills the padded view.
            Text("padding, then background")
                .padding()
                .background(.yellow)

            // Background first: it hugs the text, and the padding is outside.
            Text("background, then padding")
                .background(.yellow)
                .padding()
                .border(.gray)

            // Two borders show the layers: the inner one, then padding, then the outer.
            Text("border, padding, border")
                .border(.red)
                .padding(12)
                .border(.blue)

            // The type spells out every wrapper.
            Text(typeName)
                .font(.caption.monospaced())
                .foregroundStyle(.secondary)
                .padding(.horizontal)
        }
        .onAppear {
            print(typeName)
        }
    }

    private var typeName: String {
        let view = Text("Hi").padding().background(.yellow)
        return String(describing: type(of: view))
    }
}

// Some modifiers belong to Text itself, and those return a Text. bold(),
// italic() and foregroundStyle() are among them.
let styled: Text = Text("Hi").bold().italic()

// Most modifiers return `some View`, a new wrapping type, and it is no longer
// a Text.
// let padded: Text = Text("Hi").padding() // ERROR: cannot convert value of type 'some View' to specified type 'Text'

// TRY IT: add .background(.mint) to the first text, after the yellow one.
// Then move it before .padding(). What changes, and why?
