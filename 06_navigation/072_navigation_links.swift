// 072: Links with values
//
// A NavigationLink can carry a value instead of a view. The stack then looks
// for a .navigationDestination(for:) that handles that type and builds the
// screen from the value. This keeps "what was chosen" apart from "how to show
// it", and the destination view is only made when the link is tapped. The
// value must be Hashable.
//
// Run: ./run 72

import SwiftUI

struct Fruit: Hashable, Identifiable {
    let name: String
    let emoji: String
    let calories: Int
    var id: String { name }
}

let fruits = [
    Fruit(name: "Apple", emoji: "🍎", calories: 95),
    Fruit(name: "Banana", emoji: "🍌", calories: 105),
    Fruit(name: "Cherries", emoji: "🍒", calories: 50),
    Fruit(name: "Grapes", emoji: "🍇", calories: 62),
]

public struct Lesson: View {
    public init() {}

    public var body: some View {
        NavigationStack {
            List {
                Section("Fruit") {
                    ForEach(fruits) { fruit in
                        // The link holds only the value.
                        NavigationLink(value: fruit) {
                            Text("\(fruit.emoji)  \(fruit.name)")
                        }
                    }
                }
                Section("Numbers") {
                    // A second type, with its own destination below.
                    ForEach([1, 7, 42], id: \.self) { number in
                        NavigationLink("Number \(number)", value: number)
                    }
                }
            }
            .navigationTitle("Values")
            // One destination for each type of value. They go on a view
            // inside the stack, usually the root screen, not on the links.
            .navigationDestination(for: Fruit.self) { fruit in
                VStack(spacing: 12) {
                    Text(fruit.emoji).font(.system(size: 100))
                    Text("\(fruit.calories) calories")
                }
                .navigationTitle(fruit.name)
            }
            .navigationDestination(for: Int.self) { number in
                Text("\(number) squared is \(number * number)")
                    .font(.title)
                    .navigationTitle("Number \(number)")
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a NavigationLink(value:) for a String, without a matching
// .navigationDestination. What happens when you tap it?
