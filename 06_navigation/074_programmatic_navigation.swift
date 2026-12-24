// 074: Navigating in code
//
// Since the path is state, changing it navigates. Append to push, removeLast
// to go back, set it to [] to pop to the root, or set a whole array to jump
// several screens deep at once (as a deep link or a notification might). The
// stack animates the change for you.
//
// Run: ./run 74

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var path: [Int] = []

    public var body: some View {
        NavigationStack(path: $path) {
            VStack(spacing: 20) {
                Text("Each screen shows a level number.")
                Button("Push level 1") {
                    path.append(1)
                }
                Button("Jump straight to level 3") {
                    // Three screens at once. Back still steps through them.
                    path = [1, 2, 3]
                }
            }
            .buttonStyle(.borderedProminent)
            .navigationTitle("Levels")
            .navigationDestination(for: Int.self) { level in
                LevelScreen(level: level, path: $path)
            }
        }
        .onChange(of: path) { old, new in
            print("path: \(old) -> \(new)")
        }
    }
}

struct LevelScreen: View {
    let level: Int
    // A binding to the parent's path lets this screen navigate too.
    @Binding var path: [Int]

    var body: some View {
        VStack(spacing: 20) {
            Text("Level \(level)")
                .font(.system(size: 60, weight: .bold))
            Button("Deeper") {
                path.append(level + 1)
            }
            Button("Back one") {
                path.removeLast()
            }
            Button("Pop to root") {
                path.removeAll()
            }
        }
        .buttonStyle(.bordered)
        .navigationTitle("Level \(level)")
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a "Back two" button. What should it do on level 1, where there
// is only one screen to remove? (removeLast(2) would crash there.)
