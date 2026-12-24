// 075: Toolbars
//
// .toolbar puts buttons in the navigation bar, or in a bar at the bottom of
// the screen. Each ToolbarItem has a placement: .topBarLeading and
// .topBarTrailing for the top corners, .bottomBar for the bottom, and
// .principal for the middle, in place of the title. ToolbarItemGroup puts
// several items in one placement. Like .navigationTitle, the toolbar belongs
// to the screen inside the NavigationStack.
//
// Run: ./run 75

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var count = 0
    @State private var isStarred = false

    public var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                Text("\(count)")
                    .font(.system(size: 96, weight: .bold))
                    .monospacedDigit()
                Text("Every button on this screen is in a toolbar.")
                    .foregroundStyle(.secondary)
            }
            .navigationTitle("Counter")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Reset") { count = 0 }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Star", systemImage: isStarred ? "star.fill" : "star") {
                        isStarred.toggle()
                    }
                }
                // Several items in the bottom bar. Spacer pushes them apart.
                ToolbarItemGroup(placement: .bottomBar) {
                    Button("Down", systemImage: "minus") { count -= 1 }
                    Spacer()
                    Text(count.isMultiple(of: 2) ? "even" : "odd")
                    Spacer()
                    Button("Up", systemImage: "plus") { count += 1 }
                }
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a ToolbarItem(placement: .principal) holding a small HStack
// with an icon and the word "Counter", and see it replace the title.
