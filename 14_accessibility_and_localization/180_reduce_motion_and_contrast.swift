// 180: Reduce Motion and Increase Contrast
//
// Users can ask for less motion, more contrast, less transparency, or for
// meaning not to rely on colour alone. SwiftUI puts each setting in the
// environment, so a view reads it and adapts: a fade instead of a bounce, a
// solid background instead of a material, a symbol beside a colour. Turn
// them on in the Simulator with `xcrun simctl ui <device> increase_contrast
// enabled`, or with Accessibility Inspector's settings panel.
//
// Run: ./run 180

import SwiftUI

public struct Lesson: View {
    public init() {}

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.colorSchemeContrast) private var contrast
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    @Environment(\.accessibilityDifferentiateWithoutColor) private var withoutColor

    // A switch to try the reduced version without changing the settings.
    @State private var pretendReduceMotion = false
    @State private var expanded = false

    public var body: some View {
        let lessMotion = reduceMotion || pretendReduceMotion
        Form {
            Section("Settings, read from the environment") {
                LabeledContent("Reduce Motion", value: reduceMotion ? "on" : "off")
                LabeledContent("Contrast", value: contrast == .increased ? "increased" : "standard")
                LabeledContent("Reduce Transparency", value: reduceTransparency ? "on" : "off")
                LabeledContent("Without Colour", value: withoutColor ? "on" : "off")
            }

            Section("Motion") {
                Toggle("Pretend Reduce Motion is on", isOn: $pretendReduceMotion)
                Button(expanded ? "Shrink" : "Grow") {
                    // A big spring normally; a short fade, or nothing, when
                    // the user wants less motion.
                    withAnimation(lessMotion ? .easeInOut(duration: 0.2) : .spring(duration: 0.6, bounce: 0.6)) {
                        expanded.toggle()
                    }
                }
                RoundedRectangle(cornerRadius: 12)
                    .fill(.tint)
                    .frame(width: expanded ? 240 : 80, height: 60)
                    .scaleEffect(expanded && !lessMotion ? 1.1 : 1)
                    .opacity(lessMotion && !expanded ? 0.6 : 1)
            }

            Section("Status, without relying on colour") {
                status("Build", ok: true)
                status("Tests", ok: false)
            }
            Section("Contrast and transparency") {
                Text("Over a background")
                    .padding()
                    .foregroundStyle(contrast == .increased ? .primary : .secondary)
                    .background(reduceTransparency ? AnyShapeStyle(.background) : AnyShapeStyle(.thinMaterial), in: .capsule)
                    .listRowBackground(LinearGradient(colors: [.orange, .pink], startPoint: .leading, endPoint: .trailing))
            }
        }
        .onAppear {
            print("reduce motion \(reduceMotion), contrast \(contrast), reduce transparency \(reduceTransparency)")
        }
    }

    // Green and red alone don't work for everyone; add a shape when asked.
    func status(_ name: String, ok: Bool) -> some View {
        HStack {
            Text(name)
            Spacer()
            if withoutColor {
                Image(systemName: ok ? "checkmark.circle.fill" : "xmark.octagon.fill")
            }
            Circle().frame(width: 14)
        }
        .foregroundStyle(ok ? .green : .red)
    }
}

// TRY IT: run `xcrun simctl ui <device> increase_contrast enabled`, open this
// lesson again, and compare. Then disable it.
