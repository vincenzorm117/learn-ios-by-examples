// 037: Size classes
//
// A size class says roughly how much room there is: compact or regular, for
// each direction (lesson 005). Use it to change the layout, not the content:
// a row when there is room, a column when there is not. AnyLayout switches
// between HStackLayout and VStackLayout while keeping the same child views,
// so their state survives the change.
//
// Run: ./run 37

import SwiftUI

public struct Lesson: View {
    public init() {}

    @Environment(\.horizontalSizeClass) private var horizontal
    @Environment(\.verticalSizeClass) private var vertical

    public var body: some View {
        // Short (iPhone landscape): put the panels side by side.
        let layout = vertical == .compact || horizontal == .regular
            ? AnyLayout(HStackLayout(spacing: 16))
            : AnyLayout(VStackLayout(spacing: 16))

        VStack(spacing: 16) {
            Text("horizontal: \(name(horizontal)), vertical: \(name(vertical))")
                .font(.footnote.monospaced())
            layout {
                Panel(title: "Map", symbol: "map.fill", color: .green)
                Panel(title: "Details", symbol: "list.bullet.rectangle", color: .blue)
            }
        }
        .padding()
        .onAppear {
            print("size classes: horizontal", name(horizontal), "vertical", name(vertical))
        }
    }

    private func name(_ sizeClass: UserInterfaceSizeClass?) -> String {
        sizeClass == .compact ? "compact" : sizeClass == .regular ? "regular" : "unknown"
    }
}

struct Panel: View {
    let title: String
    let symbol: String
    let color: Color
    // Tap a panel, then rotate: AnyLayout keeps this count.
    @State private var taps = 0

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: symbol).font(.largeTitle)
            Text(title).font(.title2.bold())
            Text("tapped \(taps) times").font(.caption)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(color.opacity(0.2), in: .rect(cornerRadius: 16))
        .onTapGesture { taps += 1 }
    }
}

// An if/else between an HStack and a VStack would also work, but each branch
// is a different view (lesson 022), so the taps would reset on rotation.

// TRY IT: tap the panels, then rotate the Simulator with Command-Left Arrow.
// Then try LESSON_DEVICE="iPad Pro 13-inch (M5)" ./run 37.
