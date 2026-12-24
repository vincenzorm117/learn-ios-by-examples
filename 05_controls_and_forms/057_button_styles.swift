// 057: Button styles
//
// A button's look comes from its style, not from the button itself:
// `.buttonStyle(.bordered)`, `.borderedProminent`, `.glass` and
// `.glassProminent` (the Liquid Glass look from iOS 26) are built in. A role
// such as `.destructive` and a `.tint` adjust them. To make your own, write a
// type that conforms to ButtonStyle; it gets the label and whether the button
// is pressed. In UIKit, UIButton.Configuration plays the same part.
//
// Run: ./run 57

import SwiftUI

// A custom style: draws the label any way you like.
struct SquishyButtonStyle: ButtonStyle {
    var color: Color = .indigo

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(.white)
            .padding(.horizontal, 24)
            .padding(.vertical, 12)
            .background(color.gradient, in: .capsule)
            // Shrink a little while the finger is down.
            .scaleEffect(configuration.isPressed ? 0.9 : 1)
            .animation(.spring(duration: 0.2), value: configuration.isPressed)
    }
}

// Lets you write `.buttonStyle(.squishy)`, like the built-in ones.
extension ButtonStyle where Self == SquishyButtonStyle {
    static var squishy: SquishyButtonStyle { SquishyButtonStyle() }
}

public struct Lesson: View {
    public init() {}

    public var body: some View {
        ScrollView {
            VStack(spacing: 18) {
                Button("Automatic (plain text)") { print("automatic") }
                Button("Bordered") { print("bordered") }
                    .buttonStyle(.bordered)
                Button("Bordered prominent") { print("prominent") }
                    .buttonStyle(.borderedProminent)
                Button("Delete", role: .destructive) { print("delete") }
                    .buttonStyle(.bordered)

                HStack {
                    Button("Glass") { print("glass") }
                        .buttonStyle(.glass)
                    Button("Glass prominent") { print("glass prominent") }
                        .buttonStyle(.glassProminent)
                }

                // A style set on a container applies to every button inside.
                HStack {
                    Button("Small") {}
                        .controlSize(.small)
                    Button("Large") {}
                        .controlSize(.large)
                    Button("Green") {}
                        .tint(.green)
                }
                .buttonStyle(.borderedProminent)

                Button("Squishy") { print("squishy") }
                    .buttonStyle(.squishy)
                Button("Squishy orange") { print("squishy orange") }
                    .buttonStyle(SquishyButtonStyle(color: .orange))
            }
            .frame(maxWidth: .infinity)
            .padding()
        }
        // Glass shows best over something colorful.
        .background(LinearGradient(colors: [.teal.opacity(0.4), .purple.opacity(0.3)], startPoint: .top, endPoint: .bottom))
    }
}

#Preview {
    Lesson()
}

// TRY IT: make an OutlineButtonStyle that draws a colored border instead of
// a fill, and fades the label to half opacity while pressed.
