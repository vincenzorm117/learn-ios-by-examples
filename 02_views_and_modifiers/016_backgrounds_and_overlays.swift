// 016: Backgrounds and overlays
//
// .background puts a view behind another, and .overlay puts one in front. In
// both cases the main view decides the size: the extra view is sized to fit
// it, unlike a ZStack (lesson 025), which grows to fit everything. That makes
// them right for badges, borders and highlights. Both take an alignment.
//
// Run: ./run 16

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 30) {
            // A style with a shape: the most common background.
            Text("Capsule background")
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
                .background(.mint, in: .capsule)

            // Any view as a background, sized to the text.
            Text("A gradient behind")
                .font(.title2.bold())
                .foregroundStyle(.white)
                .padding()
                .background {
                    LinearGradient(colors: [.purple, .blue], startPoint: .topLeading, endPoint: .bottomTrailing)
                }

            // An overlay with an alignment: a badge in the top corner.
            Image(systemName: "envelope.fill")
                .font(.system(size: 60))
                .foregroundStyle(.blue)
                .overlay(alignment: .topTrailing) {
                    Text("3")
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .padding(6)
                        .background(.red, in: .circle)
                        .offset(x: 10, y: -10)
                }

            // A rounded border: an overlay that strokes the same shape.
            Text("Rounded border")
                .padding()
                .overlay {
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(.orange, lineWidth: 3)
                }

            // Layered backgrounds: the last one added is furthest back.
            Text("Layers")
                .padding(10)
                .background(.yellow)
                .padding(10)
                .background(.orange)
                .padding(10)
                .background(.red)
        }
        .padding()
    }
}

// TRY IT: put the badge at .bottomLeading instead, and remove the offset.
