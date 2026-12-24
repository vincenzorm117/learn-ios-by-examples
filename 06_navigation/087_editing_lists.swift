// 087: Editing lists
//
// Put .onDelete and .onMove on a ForEach and the list can delete and reorder
// rows. .onDelete also gives each row a swipe-to-delete. EditButton switches
// the list into edit mode, which shows delete buttons and drag handles. Both
// closures hand you index sets, which Array's remove(atOffsets:) and
// move(fromOffsets:toOffset:) understand.
//
// Run: ./run 87

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var steps = ["Wake up", "Make coffee", "Read the news", "Go for a run", "Shower"]

    public var body: some View {
        NavigationStack {
            List {
                ForEach(steps, id: \.self) { step in
                    Text(step)
                }
                // offsets are the positions of the rows to delete.
                .onDelete { offsets in
                    print("delete at \(Array(offsets))")
                    steps.remove(atOffsets: offsets)
                }
                // Move the rows at offsets so they land before position `to`.
                .onMove { offsets, to in
                    print("move \(Array(offsets)) to \(to)")
                    steps.move(fromOffsets: offsets, toOffset: to)
                }
            }
            .navigationTitle("Morning")
            .toolbar {
                // EditButton toggles edit mode and changes its own label.
                ToolbarItem(placement: .topBarTrailing) {
                    EditButton()
                }
                ToolbarItem(placement: .topBarLeading) {
                    Button("Add", systemImage: "plus") {
                        steps.append("Step \(steps.count + 1)")
                    }
                }
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: give the list a step text that appears twice ("Shower" again).
// What goes wrong with id: \.self? How would a struct with a UUID fix it?
