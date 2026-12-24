// 083: Popovers
//
// A popover is a small bubble with an arrow pointing at the view that opened
// it. On iPad it stays a bubble. On iPhone there is little room, so by
// default it turns into a sheet. .presentationCompactAdaptation(.popover)
// asks to keep it as a bubble on iPhone too, which suits small content such
// as a short tip or a few options.
//
// Run: ./run 83

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var showingTip = false
    @State private var showingAsSheet = false

    public var body: some View {
        VStack(spacing: 40) {
            Text("Two popovers. One adapts to a sheet on iPhone, one stays a bubble.")
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Button("Popover (becomes a sheet)") { showingAsSheet = true }
                .popover(isPresented: $showingAsSheet) {
                    Text("On iPhone this is a sheet. On iPad it would be a bubble.")
                        .padding()
                }

            Button("Tip", systemImage: "questionmark.circle") { showingTip = true }
                .font(.title)
                .popover(isPresented: $showingTip, arrowEdge: .top) {
                    Text("Tips should be short.")
                        .padding()
                        // Keep it a bubble even in a compact (iPhone) width.
                        .presentationCompactAdaptation(.popover)
                }
        }
        .buttonStyle(.bordered)
    }
}

#Preview {
    Lesson()
}

// TRY IT: change .popover in presentationCompactAdaptation to .sheet, then
// to .fullScreenCover.
