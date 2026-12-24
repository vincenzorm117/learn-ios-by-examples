// 073: NavigationPath
//
// Give NavigationStack a binding to a path, and the path becomes the list of
// screens on top of the root. Tapping a value link appends to it; Back removes
// the last item. When every screen uses the same type, the path can be a
// plain array. NavigationPath holds values of different types, as long as
// each is Hashable and has a .navigationDestination.
//
// Run: ./run 73

import SwiftUI

public struct Lesson: View {
    public init() {}

    // An array path: every screen shows a color name.
    @State private var colors: [String] = []
    @State private var showingMixed = false

    public var body: some View {
        NavigationStack(path: $colors) {
            List {
                Section("Pick a color") {
                    ForEach(["Red", "Green", "Blue"], id: \.self) { name in
                        NavigationLink(name, value: name)
                    }
                }
                Section("The path") {
                    // The path is ordinary state, so you can show it.
                    Text(colors.isEmpty ? "[] (at the root)" : colors.description)
                        .monospaced()
                }
                Section {
                    Button("Try NavigationPath") { showingMixed = true }
                }
            }
            .navigationTitle("Path")
            .navigationDestination(for: String.self) { name in
                ColorScreen(name: name, path: colors)
            }
        }
        // A sheet, not a push: the mixed screen has a NavigationStack of its
        // own, and a stack must never be pushed inside another stack.
        .sheet(isPresented: $showingMixed) { MixedPathScreen() }
    }
}

struct ColorScreen: View {
    let name: String
    let path: [String]

    var body: some View {
        List {
            Text("Path now: \(path.description)").monospaced()
            // Links on a pushed screen append to the same path.
            ForEach(["Red", "Green", "Blue"], id: \.self) { next in
                NavigationLink("Then \(next)", value: next)
            }
        }
        .navigationTitle(name)
    }
}

// NavigationPath is type-erased: it can hold an Int and then a String.
struct MixedPathScreen: View {
    @State private var path = NavigationPath()

    var body: some View {
        // A NavigationStack of its own, so this sheet has its own path. A
        // sheet is a fresh place to start one; a pushed screen is not.
        NavigationStack(path: $path) {
            List {
                Text("\(path.count) screens on the path")
                NavigationLink("Push the Int 3", value: 3)
                NavigationLink("Push the String \"hi\"", value: "hi")
            }
            .navigationTitle("Mixed")
            .navigationDestination(for: Int.self) { n in
                Text("An Int: \(n)").font(.title)
            }
            .navigationDestination(for: String.self) { s in
                Text("A String: \(s)").font(.title)
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add .onChange(of: colors) { print(colors) } and watch the path in
// the terminal as you push and go back.
