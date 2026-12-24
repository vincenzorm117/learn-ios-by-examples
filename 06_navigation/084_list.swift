// 084: List
//
// List shows rows that scroll, with separators, and it reuses rows as they
// scroll, so it copes with thousands of items. Give it a collection of
// Identifiable values and a closure that builds a row. You can also mix fixed
// rows with ForEach. List(selection:) lets the user pick rows. UIKit's
// version is UITableView (lesson 145).
//
// Run: ./run 84

import SwiftUI

struct City: Identifiable {
    let id = UUID()   // Identifiable needs an id that tells rows apart
    let name: String
    let country: String
    let population: Double  // millions
}

struct Town {
    let name: String
}

let cities = [
    City(name: "Tokyo", country: "Japan", population: 37.4),
    City(name: "Delhi", country: "India", population: 32.9),
    City(name: "Shanghai", country: "China", population: 29.2),
    City(name: "São Paulo", country: "Brazil", population: 22.6),
    City(name: "Mexico City", country: "Mexico", population: 22.3),
    City(name: "Cairo", country: "Egypt", population: 22.2),
]

public struct Lesson: View {
    public init() {}

    @State private var picked: City.ID?

    public var body: some View {
        NavigationStack {
            // One row per city; the closure builds each row.
            List(cities, selection: $picked) { city in
                HStack {
                    VStack(alignment: .leading) {
                        Text(city.name).font(.headline)
                        Text(city.country).font(.subheadline).foregroundStyle(.secondary)
                    }
                    Spacer()
                    Text("\(city.population, format: .number.precision(.fractionLength(1)))M")
                        .monospacedDigit()
                }
            }
            .navigationTitle("Big cities")
            .onChange(of: picked) {
                print("picked:", cities.first { $0.id == picked }?.name ?? "none")
            }
        }
    }
}

// Without an id, List can't tell rows apart. Either make the type
// Identifiable or pass id: \.name.
// let bad = List([Town(name: "Ely")]) { Text($0.name) } // ERROR: requires that 'Town' conform to 'Identifiable'

#Preview {
    Lesson()
}

// TRY IT: replace List(cities) with List { Text("Header row"); ForEach(cities)
// { ... } } to mix a fixed row with the data rows.
