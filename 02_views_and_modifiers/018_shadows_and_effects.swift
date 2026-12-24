// 018: Shadows and effects
//
// Some modifiers change how a view is drawn without changing its layout:
// shadows, blur, opacity, and blend modes, which decide how a view's colors
// mix with what is behind it. They are drawn by the GPU and cheap, but heavy
// use of blur and shadows on many views at once can slow scrolling.
//
// Run: ./run 18

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                // Shadows: a soft one, and a hard offset one.
                HStack(spacing: 24) {
                    card("soft")
                        .shadow(color: .black.opacity(0.25), radius: 10, y: 6)
                    card("hard")
                        .shadow(color: .indigo, radius: 0, x: 6, y: 6)
                }

                // Opacity and blur.
                HStack(spacing: 24) {
                    card("opacity").opacity(0.4)
                    card("blur").blur(radius: 3)
                }

                // Blend modes: two circles overlap, and the mode decides the middle.
                HStack(spacing: 16) {
                    blendSample(.normal, "normal")
                    blendSample(.multiply, "multiply")
                    blendSample(.screen, "screen")
                    blendSample(.difference, "difference")
                }

                // Color effects.
                HStack(spacing: 16) {
                    symbol.saturation(0.3)
                    symbol.grayscale(1)
                    symbol.brightness(0.3)
                    symbol.hueRotation(.degrees(120))
                }
            }
            .padding()
        }
    }

    private func card(_ title: String) -> some View {
        Text(title)
            .font(.headline)
            .frame(width: 130, height: 80)
            .background(.white, in: .rect(cornerRadius: 14))
            .overlay(RoundedRectangle(cornerRadius: 14).stroke(.gray.opacity(0.3)))
            // Flatten into one layer, so the shadow follows the card's outline
            // and not the text's letters as well.
            .compositingGroup()
    }

    private func blendSample(_ mode: BlendMode, _ name: String) -> some View {
        VStack {
            ZStack {
                Circle().fill(.yellow).frame(width: 50).offset(x: -12)
                Circle().fill(.blue).frame(width: 50).offset(x: 12)
                    .blendMode(mode)
            }
            // Blend inside this group only, not with the whole screen.
            .compositingGroup()
            .frame(height: 50)
            Text(name).font(.caption2)
        }
    }

    private var symbol: some View {
        Image(systemName: "paintpalette.fill")
            .symbolRenderingMode(.multicolor)
            .font(.system(size: 50))
    }
}

// In UIKit, shadows and opacity live on the view's CALayer (layer.shadowRadius
// and so on), and blur comes from UIVisualEffectView.

// TRY IT: animate nothing yet, but try a blur radius of 20 on the soft card,
// and a negative shadow offset on the hard one.
