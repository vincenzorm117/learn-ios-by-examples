// 041: @State: values a view owns
//
// A SwiftUI view is a struct that SwiftUI makes again and again, so its plain
// properties can't change and don't last. `@State` asks SwiftUI to keep a
// value in storage of its own, outside the struct. When the value changes,
// SwiftUI runs `body` again and updates the screen.
//
// Run: ./run 41

import SwiftUI

public struct Lesson: View {
    // `private`: state belongs to this view alone. Give it a starting value.
    @State private var count = 0
    @State private var isSunny = true

    // A plain property is fixed for this copy of the struct, even with `var`.
    private var step = 1

    public init() {}

    public var body: some View {
        // This runs each time the state changes.
        let _ = print("body ran: count = \(count), isSunny = \(isSunny)")

        VStack(spacing: 24) {
            Image(systemName: isSunny ? "sun.max.fill" : "cloud.rain.fill")
                .font(.system(size: 80))
                .foregroundStyle(isSunny ? .yellow : .gray)
                .frame(height: 100)

            Text("Count: \(count)")
                .font(.largeTitle.monospacedDigit())

            HStack {
                Button { count -= step } label: {
                    Image(systemName: "minus").frame(width: 44, height: 32)
                }
                Button { count += step } label: {
                    Image(systemName: "plus").frame(width: 44, height: 32)
                }
            }
            .buttonStyle(.bordered)
            .font(.title)

            Button(isSunny ? "Make it rain" : "Bring the sun") {
                isSunny.toggle()
            }

            // `self` is an immutable struct inside body, so a plain property
            // can't be changed. Only @State (and friends) can.
            // Button("Bigger steps") { step += 1 } // ERROR: left side of mutating operator isn't mutable: 'self' is immutable
        }
        .padding()
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a "Reset" button that sets count back to 0. Watch the terminal:
// does body run when count is already 0?
