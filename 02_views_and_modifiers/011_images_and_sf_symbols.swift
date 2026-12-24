// 011: Images and SF Symbols
//
// SF Symbols are thousands of icons built into iOS, drawn like text: they take
// a font size and weight, and line up with the words next to them. Use
// Image(systemName:) and find names in Apple's SF Symbols app. An image from
// your asset catalog is Image("name"). To change a picture's size, make it
// .resizable() first, then choose how it fits its frame.
//
// Run: ./run 11

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 24) {
            // A symbol sizes like text: font, imageScale and weight.
            HStack(spacing: 20) {
                Image(systemName: "heart.fill").imageScale(.small)
                Image(systemName: "heart.fill")
                Image(systemName: "heart.fill").imageScale(.large)
                Image(systemName: "heart.fill").font(.largeTitle.weight(.black))
            }
            .foregroundStyle(.pink)

            // Rendering modes: one color, layered opacity, your colors, or the symbol's own.
            HStack(spacing: 20) {
                Image(systemName: "cloud.sun.rain.fill")
                Image(systemName: "cloud.sun.rain.fill")
                    .symbolRenderingMode(.hierarchical)
                Image(systemName: "cloud.sun.rain.fill")
                    .symbolRenderingMode(.palette)
                    .foregroundStyle(.gray, .orange, .blue)
                Image(systemName: "cloud.sun.rain.fill")
                    .symbolRenderingMode(.multicolor)
            }
            .font(.system(size: 40))
            .foregroundStyle(.indigo)
            .padding()
            // A darker backdrop, so the multicolor symbol's white cloud shows.
            .background(.teal.opacity(0.3), in: .rect(cornerRadius: 16))

            // A variable value fills part of a symbol, from 0 to 1.
            HStack(spacing: 20) {
                ForEach([0.0, 0.3, 0.6, 1.0], id: \.self) { level in
                    Image(systemName: "wifi", variableValue: level)
                }
            }
            .font(.largeTitle)

            // resizable() lets an image stretch; scaledToFit keeps its shape.
            HStack(spacing: 16) {
                VStack {
                    Image(systemName: "star.fill")
                        .resizable()
                        .frame(width: 140, height: 70)
                        .border(.gray)
                    Text("stretched").font(.caption)
                }
                VStack {
                    Image(systemName: "star.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 140, height: 70)
                        .border(.gray)
                    Text("scaledToFit").font(.caption)
                }
            }
            .foregroundStyle(.orange)
        }
        .padding()
    }
}

// A symbol name is checked only at run time. A wrong name shows nothing and
// logs a message, so watch for typos. In UIKit: UIImage(systemName:) returns
// nil for a wrong name.

// TRY IT: show "battery.100percent.bolt" in .palette mode with green and
// yellow.
