// 032: ScrollView
//
// A ScrollView shows content bigger than the screen and lets the user drag it.
// It offers its content unlimited space along its axis, so a VStack inside
// grows as tall as its rows. It scrolls vertically by default; pass
// .horizontal for a row. A ScrollView builds all of its content at once,
// even the parts off screen: count the rows printed in the terminal.
//
// Run: ./run 32

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Featured")
                    .font(.title2.bold())
                    .padding(.horizontal)

                // A horizontal ScrollView inside a vertical one.
                ScrollView(.horizontal) {
                    HStack(spacing: 12) {
                        ForEach(1...10, id: \.self) { n in
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color(hue: Double(n) / 10, saturation: 0.6, brightness: 0.9))
                                .frame(width: 140, height: 90)
                                .overlay(Text("Card \(n)").bold())
                        }
                    }
                    .padding(.horizontal)
                }
                .scrollIndicators(.hidden)

                Text("All rows")
                    .font(.title2.bold())
                    .padding(.horizontal)

                VStack(spacing: 8) {
                    ForEach(1...40, id: \.self) { n in
                        Row(number: n)
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}

struct Row: View {
    let number: Int

    var body: some View {
        // Printed for all 40 rows at launch, not only the visible ones.
        let _ = print("building row \(number)")
        Text("Row \(number)")
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(.background.secondary, in: .rect(cornerRadius: 10))
    }
}

// In UIKit, a UIScrollView needs its content size spelled out with Auto
// Layout (lesson 139); SwiftUI measures the content for you.

// TRY IT: make it 2000 rows. Does the screen take longer to appear? The next
// lesson fixes that.
