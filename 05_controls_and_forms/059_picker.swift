// 059: Picker
//
// A Picker chooses one value from a list. It takes a binding to the selection
// and a list of views; each view's `.tag(value)` says which value it stands
// for. ForEach over an enum's cases tags each row with its case for you.
// The tag's type must match the selection's type exactly, or nothing is
// selected. Outside a Form the default look is a menu button that shows only
// the current choice, so each picker here sits next to a label of its own.
//
// Run: ./run 59

import SwiftUI

enum Flavor: String, CaseIterable, Identifiable {
    case vanilla, chocolate, strawberry
    var id: Self { self } // ForEach uses the id as the tag
}

public struct Lesson: View {
    @State private var flavor = Flavor.chocolate
    @State private var scoops = 2
    @State private var topping: String? = nil

    public init() {}

    public var body: some View {
        VStack(spacing: 24) {
            // Rows from an enum: the tag is each case.
            HStack {
                Text("Flavor")
                Spacer()
                Picker("Flavor", selection: $flavor) {
                    ForEach(Flavor.allCases) { flavor in
                        Text(flavor.rawValue.capitalized)
                    }
                }
            }

            // Hand-written rows with explicit tags.
            HStack {
                Text("Scoops")
                Spacer()
                Picker("Scoops", selection: $scoops) {
                    Text("One").tag(1)
                    Text("Two").tag(2)
                    Text("Three").tag(3)
                }
            }

            // An optional selection: tag every row with an optional, so the
            // types match, and use nil for "none".
            HStack {
                Text("Topping")
                Spacer()
                Picker("Topping", selection: $topping) {
                    Text("None").tag(String?.none)
                    ForEach(["Sprinkles", "Nuts", "Sauce"], id: \.self) { name in
                        Text(name).tag(Optional(name))
                    }
                }
            }

            Text("\(scoops) × \(flavor.rawValue)\(topping.map { " with \($0.lowercased())" } ?? "")")
                .font(.title2)
        }
        .padding()
        .onChange(of: flavor) { print("flavor: \(flavor)") }
        .onChange(of: topping) { print("topping: \(topping ?? "none")") }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a Size enum (small, medium, large) and a picker for it. What
// happens if you tag the rows with strings instead of Size values?
