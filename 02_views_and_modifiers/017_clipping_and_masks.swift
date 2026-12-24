// 017: Clipping and masks
//
// A view may draw outside its frame: a scaled-to-fill image does, for
// example. .clipped() cuts it off at the frame, and .clipShape() cuts it to a
// shape, such as a circle for an avatar. A mask goes further: it uses another
// view's opacity, so a gradient mask fades a view out.
//
// Run: ./run 17

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 28) {
            HStack(spacing: 70) {
                // scaledToFill overflows its 100 x 100 frame: the border shows the frame.
                picture
                    .scaledToFill()
                    .frame(width: 100, height: 100)
                    .border(.red)
                // The same, clipped to the frame.
                picture
                    .scaledToFill()
                    .frame(width: 100, height: 100)
                    .clipped()
            }
            .zIndex(1)

            HStack(spacing: 70) {
                // Clip to any shape.
                picture
                    .scaledToFill()
                    .frame(width: 100, height: 100)
                    .clipShape(.circle)
                picture
                    .scaledToFill()
                    .frame(width: 100, height: 100)
                    .clipShape(.rect(cornerRadius: 24))
            }

            // A mask: where the mask is opaque the view shows; where clear, it vanishes.
            Text("Fading away")
                .font(.system(size: 44, weight: .heavy))
                .foregroundStyle(.blue)
                .mask {
                    LinearGradient(colors: [.black, .clear], startPoint: .leading, endPoint: .trailing)
                }

            // A mask can be a symbol: here a gradient shows through a star.
            LinearGradient(colors: [.yellow, .orange, .red], startPoint: .top, endPoint: .bottom)
                .frame(width: 120, height: 120)
                .mask {
                    Image(systemName: "star.fill")
                        .resizable()
                        .scaledToFit()
                }
        }
        .padding()
    }

    // A wide picture, twice as wide as it is tall, stands in for a photo.
    private var picture: some View {
        Image(systemName: "mountain.2.fill")
            .resizable()
            .foregroundStyle(.green)
            .background(.cyan.opacity(0.3))
    }
}

// Clipping only changes what is drawn. Taps can still land on the hidden
// parts; .contentShape(.circle) makes the tap area match too.

// TRY IT: mask the text with a Capsule instead of a gradient.
