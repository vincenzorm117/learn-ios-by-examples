// 058: Toggle
//
// A Toggle switches a Bool through a binding. Its label can be a string or
// any view. `.toggleStyle(.switch)` is the usual look on iPhone;
// `.toggleStyle(.button)` draws a button that stays pressed while on. In
// UIKit this is UISwitch with a target and action; here the binding does it.
//
// Run: ./run 58

import SwiftUI

public struct Lesson: View {
    @State private var wifi = true
    @State private var bluetooth = false
    @State private var bold = false
    @State private var italic = true
    @State private var alarms = [true, false, true]

    public init() {}

    public var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Toggle("Wi-Fi", isOn: $wifi)

            // A view as the label, and a tint for the "on" color.
            Toggle(isOn: $bluetooth) {
                Label("Bluetooth", systemImage: "antenna.radiowaves.left.and.right")
            }
            .tint(.green)

            // Button-style toggles, good for toolbars and formatting bars.
            HStack {
                Toggle("Bold", systemImage: "bold", isOn: $bold)
                Toggle("Italic", systemImage: "italic", isOn: $italic)
            }
            .toggleStyle(.button)
            .labelStyle(.iconOnly)

            Text("Sample text")
                .bold(bold)
                .italic(italic)

            Divider()

            // One toggle for many values: shows "mixed" when they differ.
            Toggle("All alarms", sources: $alarms, isOn: \.self)
            ForEach(alarms.indices, id: \.self) { index in
                Toggle("Alarm \(index + 1)", isOn: $alarms[index])
                    .padding(.leading)
            }

            // A toggle that can't be changed right now.
            Toggle("Airplane mode (disabled)", isOn: .constant(false))
                .disabled(true)
        }
        .padding()
        .onChange(of: wifi) { print("Wi-Fi \(wifi ? "on" : "off")") }
    }
}

#Preview {
    Lesson()
}

// TRY IT: hide the Bluetooth toggle while Wi-Fi is off, using `if`.
