// 023: ForEach
//
// ForEach makes one view for each item in a collection. It is not a loop that
// runs once: SwiftUI must tell the items apart from one body call to the next,
// to know which views to keep, move or remove. So every item needs a stable
// id: either the item is Identifiable, or you name a property with `id:`.
//
// Run: ./run 23

import SwiftUI

// Identifiable means "has an `id` property that is unique and stable".
struct Planet: Identifiable {
    let id = UUID()
    let name: String
    let moons: Int
}

public struct Lesson: View {
    public init() {}

    private let planets = [
        Planet(name: "Mercury", moons: 0),
        Planet(name: "Earth", moons: 1),
        Planet(name: "Mars", moons: 2),
        Planet(name: "Neptune", moons: 16),
    ]
    private let colors: [Color] = [.red, .orange, .yellow, .green, .blue, .purple]

    public var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // A range of Ints: each number is its own id.
            HStack {
                ForEach(1...5, id: \.self) { n in
                    Text("\(n)")
                        .frame(width: 44, height: 44)
                        .background(.blue.opacity(Double(n) / 5), in: .circle)
                }
            }

            // Identifiable items need no id: argument.
            ForEach(planets) { planet in
                HStack {
                    Text(planet.name).font(.headline)
                    Spacer()
                    Text("\(planet.moons) \(planet.moons == 1 ? "moon" : "moons")").foregroundStyle(.secondary)
                }
            }

            // Values that are unique and Hashable can be their own id.
            HStack(spacing: 6) {
                ForEach(colors, id: \.self) { color in
                    RoundedRectangle(cornerRadius: 6).fill(color).frame(height: 40)
                }
            }

            // Need the position too? enumerated(), with the offset as the id.
            ForEach(Array(planets.prefix(3).enumerated()), id: \.offset) { index, planet in
                Text("\(index + 1). \(planet.name)")
            }
        }
        .padding()
    }
}

// Strings are not Identifiable, so a list of them needs `id: \.self`.
@MainActor
func letters() -> some View {
    // ForEach(["a", "b"]) { Text($0) } // ERROR: requires that 'String' conform to 'Identifiable'
    ForEach(["a", "b"], id: \.self) { Text($0) }
}

// TRY IT: add Jupiter (95 moons) to the planets. Then sort the planets by
// their number of moons, largest first.
