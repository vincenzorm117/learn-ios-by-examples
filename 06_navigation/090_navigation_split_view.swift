// 090: NavigationSplitView
//
// NavigationSplitView shows a sidebar list and a detail side by side, or
// three columns: sidebar, content and detail. On iPad and Mac the columns sit
// next to each other. On iPhone there is room for only one, so it collapses
// into a stack: the sidebar is the root screen and picking a row pushes the
// detail. The selection binding is what connects the columns.
//
// Run: ./run 90

import SwiftUI

struct Animal: Identifiable, Hashable {
    let name: String
    let symbol: String
    let fact: String
    var id: String { name }
}

let animals = [
    Animal(name: "Cat", symbol: "cat.fill", fact: "Cats sleep for 12 to 16 hours a day."),
    Animal(name: "Dog", symbol: "dog.fill", fact: "A dog's nose print is unique, like a fingerprint."),
    Animal(name: "Bird", symbol: "bird.fill", fact: "Some birds can sleep while flying."),
    Animal(name: "Fish", symbol: "fish.fill", fact: "Fish were here long before the dinosaurs."),
    Animal(name: "Tortoise", symbol: "tortoise.fill", fact: "Tortoises can live for over 150 years."),
]

public struct Lesson: View {
    public init() {}

    @State private var selected: Animal?
    @State private var visibility = NavigationSplitViewVisibility.all

    public var body: some View {
        NavigationSplitView(columnVisibility: $visibility) {
            // The sidebar. A List with a selection binding drives the detail.
            List(animals, selection: $selected) { animal in
                // Inside a split view, a NavigationLink(value:) sets the
                // list's selection instead of pushing.
                NavigationLink(value: animal) {
                    Label(animal.name, systemImage: animal.symbol)
                }
            }
            .navigationTitle("Animals")
        } detail: {
            if let selected {
                VStack(spacing: 20) {
                    Image(systemName: selected.symbol)
                        .font(.system(size: 100))
                        .foregroundStyle(.tint)
                    Text(selected.fact)
                        .multilineTextAlignment(.center)
                        .padding()
                }
                .navigationTitle(selected.name)
            } else {
                // Seen on iPad before anything is picked.
                ContentUnavailableView("Pick an animal", systemImage: "pawprint")
            }
        }
        .onChange(of: selected) {
            print("selected: \(selected?.name ?? "nothing")")
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: run it on an iPad simulator and rotate it (Command-Right Arrow).
// Then try .navigationSplitViewStyle(.balanced).
