// 021: Custom ViewModifiers
//
// When the same chain of modifiers appears again and again, give it a name.
// A ViewModifier is a struct with a body(content:) method: it takes the view
// it is applied to and returns a new one. A small View extension then lets
// you write .cardStyle() like any built-in modifier. A modifier can have
// properties of its own, and even @State.
//
// Run: ./run 21

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 20) {
            Text("A plain card")
                .cardStyle()
            Text("A pink card")
                .cardStyle(color: .pink)
            Label("Works on any view", systemImage: "wand.and.stars")
                .cardStyle(color: .teal)

            // .modifier(...) is the long form the extension wraps.
            Text("Applied with .modifier")
                .modifier(CardStyle(color: .orange))

            Text("Tap to highlight")
                .highlightOnTap()
        }
        .padding()
    }
}

struct CardStyle: ViewModifier {
    var color: Color = .blue

    func body(content: Content) -> some View {
        content
            .font(.headline)
            .foregroundStyle(.white)
            .padding()
            .frame(maxWidth: .infinity)
            .background(color.gradient, in: .rect(cornerRadius: 14))
            .shadow(color: color.opacity(0.4), radius: 6, y: 3)
    }
}

// A modifier with its own state (lesson 041): each view it's applied to gets
// its own copy.
struct HighlightOnTap: ViewModifier {
    @State private var isOn = false

    func body(content: Content) -> some View {
        content
            .padding()
            .background(isOn ? .yellow : .clear, in: .capsule)
            .onTapGesture {
                isOn.toggle()
                print("highlight:", isOn)
            }
    }
}

extension View {
    func cardStyle(color: Color = .blue) -> some View {
        modifier(CardStyle(color: color))
    }

    func highlightOnTap() -> some View {
        modifier(HighlightOnTap())
    }
}

// TRY IT: add a `cornerRadius` property to CardStyle, with a default of 14.
