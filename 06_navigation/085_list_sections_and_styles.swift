// 085: Sections and list styles
//
// Section splits a list into groups, each with an optional header and footer.
// .listStyle changes the look: .insetGrouped (rounded groups, as in Settings),
// .plain (edge to edge), .grouped and .sidebar. A Form (lesson 067) is a List
// with the inset grouped style and some extra rules for controls.
//
// Run: ./run 85

import SwiftUI

enum Style: String, CaseIterable {
    case insetGrouped = "Inset grouped"
    case plain = "Plain"
    case grouped = "Grouped"
}

public struct Lesson: View {
    public init() {}

    @State private var style = Style.insetGrouped

    let fruit = ["Apple", "Pear", "Plum"]
    let vegetables = ["Carrot", "Leek", "Pea"]

    public var body: some View {
        NavigationStack {
            List {
                // A section with no header, holding a control.
                Section {
                    Picker("Style", selection: $style) {
                        ForEach(Style.allCases, id: \.self) { Text($0.rawValue) }
                    }
                }
                Section("Fruit") {
                    ForEach(fruit, id: \.self) { Text($0) }
                }
                Section {
                    ForEach(vegetables, id: \.self) { Text($0) }
                } header: {
                    Label("Vegetables", systemImage: "carrot")
                } footer: {
                    Text("A footer explains the section above it.")
                }
            }
            .styled(style)
            .navigationTitle("Sections")
        }
    }
}

extension View {
    // listStyle needs a concrete style type, not an enum value, so a switch
    // picks one. Each branch is a different type, hence @ViewBuilder.
    @ViewBuilder
    func styled(_ style: Style) -> some View {
        switch style {
        case .insetGrouped: listStyle(.insetGrouped)
        case .plain: listStyle(.plain)
        case .grouped: listStyle(.grouped)
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add .listRowBackground(Color.yellow.opacity(0.3)) to one Text, and
// .listSectionSpacing(.compact) to the List.
