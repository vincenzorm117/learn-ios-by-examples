// 025: Stacks
//
// Most SwiftUI layout is stacks inside stacks. VStack puts views in a column,
// HStack in a row, and ZStack on top of each other, first at the back. A stack
// is only as big as it needs to be to hold its children. Layout always goes
// the same way: the parent offers a size, each child picks its own size, and
// the parent places the children.
//
// Run: ./run 25

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 30) {
            // A column.
            VStack {
                Text("VStack")
                Text("one")
                Text("two")
            }
            .padding()
            .border(.blue)

            // A row.
            HStack {
                Text("HStack")
                Text("one")
                Text("two")
            }
            .padding()
            .border(.green)

            // Layers: the first child is at the back.
            ZStack {
                RoundedRectangle(cornerRadius: 20).fill(.orange)
                    .frame(width: 160, height: 100)
                Circle().fill(.yellow)
                    .frame(width: 70)
                Text("ZStack").bold()
            }

            // Stacks nest to make any layout: a row with a column inside.
            HStack(spacing: 14) {
                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 50))
                    .foregroundStyle(.purple)
                VStack(alignment: .leading) {
                    Text("Ada Lovelace").font(.headline)
                    Text("Wrote the first program").foregroundStyle(.secondary)
                }
            }
            .padding()
            .border(.purple)
        }
        .padding()
    }
}

// In UIKit, UIStackView does the job of VStack and HStack (lesson 134). For a
// ZStack you add subviews on top of each other.

// TRY IT: turn the nested HStack into a VStack. What else would you change to
// make it look good?
