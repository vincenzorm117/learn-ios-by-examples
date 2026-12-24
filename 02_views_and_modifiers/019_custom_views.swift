// 019: Custom views
//
// When a body grows long, or a piece repeats, move it into a view of its own:
// a struct with the data it needs as properties. Swift writes the memberwise
// init for you. Small views cost nothing at run time, and they make the parent
// read like an outline. A view's properties are its inputs: the parent passes
// them in, and the view decides how to show them.
//
// Run: ./run 19

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 14) {
            Text("Team")
                .font(.largeTitle.bold())
                .frame(maxWidth: .infinity, alignment: .leading)
            PersonRow(name: "Ada Lovelace", role: "Engineer", color: .purple)
            PersonRow(name: "Grace Hopper", role: "Admiral", color: .blue)
            PersonRow(name: "Alan Turing", role: "Mathematician", color: .green, isOnline: false)
        }
        .padding()
    }
}

struct PersonRow: View {
    let name: String
    let role: String
    let color: Color
    var isOnline = true // a default value makes the argument optional

    var body: some View {
        HStack(spacing: 14) {
            Avatar(initials: initials, color: color)
            VStack(alignment: .leading) {
                Text(name).font(.headline)
                Text(role).foregroundStyle(.secondary)
            }
            Spacer()
            Circle()
                .fill(isOnline ? .green : .gray)
                .frame(width: 10, height: 10)
        }
        .padding()
        .background(.background.secondary, in: .rect(cornerRadius: 14))
    }

    // Plain Swift logic can live in the view too.
    private var initials: String {
        name.split(separator: " ").compactMap(\.first).map(String.init).joined()
    }
}

// A view used inside another view.
struct Avatar: View {
    let initials: String
    let color: Color

    var body: some View {
        Text(initials)
            .font(.headline)
            .foregroundStyle(.white)
            .frame(width: 44, height: 44)
            .background(color.gradient, in: .circle)
    }
}

// The memberwise init lists every property without a default value, in order.
@MainActor
func makeRow() -> PersonRow {
    // return PersonRow(name: "Ada") // ERROR: missing arguments for parameters 'role', 'color' in call
    return PersonRow(name: "Ada", role: "Pilot", color: .red)
}

// TRY IT: add a `badge: Int?` property to PersonRow, with a default of nil,
// and show it in a capsule when it is set.
