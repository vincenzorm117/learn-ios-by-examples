// 024: Glass and materials
//
// A material is a frosted, translucent background that lets colors behind it
// show through, blurred. iOS 26 adds Liquid Glass: a material that also bends
// light at its edges and reacts to touch. Tab bars, toolbars and sheets use it
// for you. For your own floating controls, use .glassEffect() or the .glass
// button styles, and group nearby glass in a GlassEffectContainer so the
// shapes can blend together.
//
// Run: ./run 24

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        ZStack {
            // Something busy behind, so the effects have something to show.
            LinearGradient(colors: [.orange, .pink, .purple, .blue], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            Image(systemName: "sparkles")
                .font(.system(size: 300))
                .foregroundStyle(.yellow.opacity(0.6))

            VStack(spacing: 22) {
                // Materials, from thin (more see-through) to thick.
                HStack(spacing: 8) {
                    sample("ultraThin", .ultraThinMaterial)
                    sample("regular", .regularMaterial)
                    sample("thick", .thickMaterial)
                }

                // Glass on any view, in any shape.
                Text("glassEffect()")
                    .font(.headline)
                    .padding()
                    .glassEffect()

                // Tinted, and interactive: it reacts when touched.
                Label("Tinted, interactive", systemImage: "hand.tap")
                    .padding()
                    .glassEffect(.regular.tint(.blue.opacity(0.5)).interactive(), in: .rect(cornerRadius: 16))

                // Glass views close together in a container blend into each other.
                GlassEffectContainer(spacing: 20) {
                    HStack(spacing: 8) {
                        ForEach(["pencil", "eraser", "scissors"], id: \.self) { name in
                            Image(systemName: name)
                                .font(.title2)
                                .frame(width: 56, height: 56)
                                .glassEffect(.regular.interactive())
                        }
                    }
                }

                // Button styles made of glass.
                HStack {
                    Button("Glass") {}
                        .buttonStyle(.glass)
                    Button("Prominent") {}
                        .buttonStyle(.glassProminent)
                }
                .controlSize(.large)
            }
            .padding()
        }
    }

    private func sample(_ name: String, _ material: Material) -> some View {
        Text(name)
            .font(.caption.bold())
            .frame(maxWidth: .infinity, minHeight: 70)
            .background(material, in: .rect(cornerRadius: 12))
    }
}

// Use glass for the layer that floats above content, such as controls, not
// for the content itself. .clear glass is more see-through, for use over
// photos and video. UIKit has the same with UIGlassEffect in a
// UIVisualEffectView.

// TRY IT: change the container's spacing to 40 and the HStack's spacing to
// 30. When the gap is smaller than the container's spacing, the shapes merge.
