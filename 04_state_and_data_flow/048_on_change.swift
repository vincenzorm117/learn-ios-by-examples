// 048: onChange: doing something when a value changes
//
// `body` should only describe the screen, not do work. To act when a value
// changes, such as saving or logging, use `.onChange(of: value)`. Its closure
// gets the old and the new value. `initial: true` also runs it once when the
// view appears. The value must be Equatable, so SwiftUI can tell it changed.
//
// Run: ./run 48

import SwiftUI

public struct Lesson: View {
    @State private var volume = 5.0
    @State private var isMuted = false
    @State private var history: [String] = []

    public init() {}

    public var body: some View {
        VStack(spacing: 20) {
            Image(systemName: isMuted ? "speaker.slash.fill" : "speaker.wave.3.fill")
                .font(.system(size: 60))
                .frame(height: 80)
            Text("Volume \(Int(volume))")
                .font(.title.monospacedDigit())

            Slider(value: $volume, in: 0...10, step: 1)
            Toggle("Mute", isOn: $isMuted)

            List(history.reversed(), id: \.self) { line in
                Text(line).font(.caption.monospaced())
            }
            .listStyle(.plain)
        }
        .padding()
        // Old and new values, for comparing.
        .onChange(of: volume) { oldValue, newValue in
            log("volume \(Int(oldValue)) -> \(Int(newValue))")
            // One change can cause another. Avoid loops that never settle.
            if newValue == 0 { isMuted = true }
        }
        // No parameters: read the current value. Runs at launch too.
        .onChange(of: isMuted, initial: true) {
            log(isMuted ? "muted" : "sound on")
        }
    }

    private func log(_ line: String) {
        print(line)
        history.append("\(history.count + 1). \(line)")
    }
}

#Preview {
    Lesson()
}

// TRY IT: when the user unmutes while the volume is 0, set the volume to 3.
