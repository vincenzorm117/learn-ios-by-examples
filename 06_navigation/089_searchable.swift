// 089: Search
//
// .searchable adds a search field to the screen inside a NavigationStack and
// binds its text to your state. Filtering is up to you: compute the matching
// items from the text. searchScopes adds buttons under the field to narrow
// the search, and searchSuggestions offers completions while the user types.
// .searchCompletion fills the field when a suggestion is tapped.
//
// Run: ./run 89

import SwiftUI

enum Kind: String, CaseIterable {
    case all = "All", fruit = "Fruit", vegetable = "Vegetables"
}

struct Food: Identifiable {
    let name: String
    let kind: Kind
    var id: String { name }
}

let foods = [
    Food(name: "Apple", kind: .fruit), Food(name: "Apricot", kind: .fruit),
    Food(name: "Banana", kind: .fruit), Food(name: "Blueberry", kind: .fruit),
    Food(name: "Asparagus", kind: .vegetable), Food(name: "Broccoli", kind: .vegetable),
    Food(name: "Beetroot", kind: .vegetable), Food(name: "Cabbage", kind: .vegetable),
]

// Plain logic, kept apart from the view so it's easy to test.
func matches(_ foods: [Food], text: String, kind: Kind) -> [Food] {
    foods.filter { food in
        (kind == .all || food.kind == kind)
            && (text.isEmpty || food.name.localizedStandardContains(text))
    }
}

public struct Lesson: View {
    public init() {}

    @State private var text = ""
    @State private var scope = Kind.all

    public var body: some View {
        NavigationStack {
            List(matches(foods, text: text, kind: scope)) { food in
                LabeledContent(food.name, value: food.kind.rawValue)
            }
            .overlay {
                // A standard empty state when nothing matches.
                if matches(foods, text: text, kind: scope).isEmpty {
                    ContentUnavailableView.search(text: text)
                }
            }
            .navigationTitle("Food")
            .searchable(text: $text, prompt: "Fruit or vegetable")
            .searchScopes($scope) {
                ForEach(Kind.allCases, id: \.self) { Text($0.rawValue) }
            }
            .searchSuggestions {
                // Suggestions show while the field is active and non-empty.
                if !text.isEmpty {
                    ForEach(matches(foods, text: text, kind: scope).prefix(3)) { food in
                        Text(food.name).searchCompletion(food.name)
                    }
                }
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add placement: .navigationBarDrawer(displayMode: .always) to
// .searchable so the field never scrolls out of sight.
