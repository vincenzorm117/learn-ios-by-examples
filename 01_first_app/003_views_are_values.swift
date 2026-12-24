// 003: Views are values
//
// A SwiftUI view is a small struct that describes part of the screen. It is
// not the thing on screen. SwiftUI calls `body` to read the description, and
// calls it again whenever something the view depends on changes, then updates
// the screen to match. Views are made and thrown away all the time, so keep
// init and body cheap. Tap the button and watch the terminal.
//
// Run: ./run 3

import SwiftUI

public struct Lesson: View {
    public init() {
        print("Lesson.init")
    }

    public var body: some View {
        // `let _ =` lets you run a statement inside a body, handy for logging.
        let _ = print("Lesson.body")
        VStack(spacing: 24) {
            Text("Views are values")
                .font(.largeTitle.bold())
            Counter()
            // A view is tiny: just its stored properties.
            Text("MemoryLayout<Badge>.size = \(MemoryLayout<Badge>.size) bytes")
                .font(.footnote.monospaced())
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

struct Counter: View {
    // @State keeps a value alive between body calls (lesson 041). Changing
    // it makes SwiftUI call this body again, but not Lesson's body.
    @State private var count = 0

    init() {
        print("Counter.init")
    }

    var body: some View {
        let _ = print("Counter.body, count = \(count)")
        VStack(spacing: 16) {
            Button("Tap me") {
                count += 1
            }
            .buttonStyle(.borderedProminent)
            // A new Badge value is made every time this body runs.
            Badge(number: count)
        }
    }
}

struct Badge: View {
    let number: Int

    init(number: Int) {
        self.number = number
        print("  Badge.init(number: \(number))")
    }

    var body: some View {
        let _ = print("  Badge.body")
        Text("\(number)")
            .font(.system(size: 64, weight: .bold, design: .rounded))
            .monospacedDigit()
    }
}

// A view is a struct, and body can't change it. A plain `var` would be lost
// anyway when the next value of the view replaces this one.
struct Broken: View {
    var taps = 0

    var body: some View {
        Button("Tap") {
            // taps += 1 // ERROR: left side of mutating operator isn't mutable: 'self' is immutable
        }
    }
}

// TRY IT: tap a few times. Why is "Lesson.body" printed only once, while
// "Badge.init" is printed on every tap?
