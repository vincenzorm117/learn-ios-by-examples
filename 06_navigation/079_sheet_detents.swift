// 079: Sheet detents
//
// A sheet doesn't have to cover the screen. .presentationDetents lists the
// heights it may rest at: .medium (about half), .large (full), a .fraction,
// or a fixed .height. With more than one, the user drags between them, and a
// binding tells you which one it's at. .presentationDragIndicator shows the
// little grab bar at the top. Maps and Music use sheets like this.
//
// Run: ./run 79

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var showing = false
    @State private var detent = PresentationDetent.medium

    public var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "map")
                .font(.system(size: 80))
                .foregroundStyle(.tint)
            Text("Tap the button, then drag the sheet up and down.")
                .multilineTextAlignment(.center)
            Button("Show sheet") { showing = true }
                .buttonStyle(.borderedProminent)
        }
        .padding()
        .sheet(isPresented: $showing) {
            VStack(spacing: 16) {
                Text(name(of: detent))
                    .font(.title.bold())
                Text("The sheet may rest at any of three heights.")
                    .foregroundStyle(.secondary)
                Button("Make it small") { detent = .height(160) }
            }
            .padding(.top, 30)
            .frame(maxHeight: .infinity, alignment: .top)
            // The heights it may rest at, and which one it is at now.
            .presentationDetents([.height(160), .medium, .large], selection: $detent)
            .presentationDragIndicator(.visible)
            // Lets the screen behind stay usable at the smaller heights.
            .presentationBackgroundInteraction(.enabled(upThrough: .medium))
        }
    }

    func name(of detent: PresentationDetent) -> String {
        switch detent {
        case .medium: "Medium"
        case .large: "Large"
        default: "Small (160 points)"
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add .fraction(0.25) to the list, and change name(of:) to name it.
