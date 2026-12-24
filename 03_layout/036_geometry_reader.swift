// 036: GeometryReader and onGeometryChange
//
// Sometimes a view needs to know its size or position. GeometryReader takes
// all the space it is offered and passes a proxy with that size, and with
// frames in other coordinate spaces, to its content. Because it is greedy, it
// changes the layout around it. .onGeometryChange reads a view's geometry
// without changing its layout, and calls you when the value changes.
//
// Run: ./run 36

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var textWidth: CGFloat = 0
    @State private var sliderValue = 0.5

    public var body: some View {
        VStack(spacing: 24) {
            // GeometryReader: draw a bar that is a fraction of the width offered.
            GeometryReader { proxy in
                ZStack(alignment: .leading) {
                    Capsule().fill(.gray.opacity(0.2))
                    Capsule().fill(.green)
                        .frame(width: proxy.size.width * sliderValue)
                }
                .overlay(Text("\(Int(proxy.size.width)) x \(Int(proxy.size.height)) points").font(.caption.bold()))
            }
            .frame(height: 30) // without this it would fill the screen

            Slider(value: $sliderValue)

            // Frames in other coordinate spaces.
            GeometryReader { proxy in
                let frame = proxy.frame(in: .global)
                Text("This box starts at y = \(Int(frame.minY)) on screen")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.orange.opacity(0.2))
            }
            .frame(height: 80)

            // onGeometryChange: the text keeps its natural size; we just listen.
            Text("Measure me, I am a sentence")
                .font(.title3)
                .onGeometryChange(for: CGFloat.self) { proxy in
                    proxy.size.width
                } action: { width in
                    textWidth = width
                    print("text width:", width)
                }
            Rectangle()
                .fill(.blue)
                .frame(width: textWidth, height: 6)
            Text("The blue bar matches the text: \(Int(textWidth)) points")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

// Reach for these last: stacks, frames and the layouts in this section solve
// most problems without measuring. GeometryReader is closest to UIKit's
// habit of reading view.bounds in layoutSubviews.

// TRY IT: make the text bigger with .font(.largeTitle) and watch the blue bar
// follow it.
