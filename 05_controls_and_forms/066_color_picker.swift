// 066: ColorPicker
//
// A ColorPicker shows a swatch; tapping it opens the system color panel with
// a grid, a spectrum and sliders. It edits a Color through a binding.
// `supportsOpacity: false` hides the opacity slider. To store or show the
// numbers, resolve the Color in an environment: a Color may look different in
// light and dark mode, so its components depend on where it is shown.
//
// Run: ./run 66

import SwiftUI

public struct Lesson: View {
    @State private var fill = Color.orange
    @State private var border = Color.indigo
    @Environment(\.self) private var environment // all the values, to resolve colors

    public init() {}

    public var body: some View {
        VStack(spacing: 24) {
            RoundedRectangle(cornerRadius: 24)
                .fill(fill)
                .stroke(border, lineWidth: 8)
                .frame(width: 200, height: 200)

            ColorPicker("Fill", selection: $fill)
            ColorPicker("Border (no opacity)", selection: $border, supportsOpacity: false)

            Text(hex(fill))
                .font(.title2.monospaced())
        }
        .padding()
        .onChange(of: fill) { print("fill is now \(hex(fill))") }
    }

    // Color.Resolved holds the red, green, blue and opacity as Floats, 0...1.
    private func hex(_ color: Color) -> String {
        let c = color.resolve(in: environment)
        let parts = [c.red, c.green, c.blue].map { component in
            String(format: "%02X", Int((min(max(component, 0), 1) * 255).rounded()))
        }
        return "#" + parts.joined() + String(format: "  opacity %.2f", c.opacity)
    }
}

#Preview {
    Lesson()
}

// TRY IT: add three buttons with preset colors that set `fill`. Does the
// ColorPicker's swatch follow?
