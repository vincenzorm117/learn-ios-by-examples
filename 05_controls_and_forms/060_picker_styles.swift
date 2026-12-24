// 060: Picker styles
//
// The same Picker can look many ways. `.pickerStyle(...)` chooses: `.menu`
// pops up a menu, `.segmented` shows every choice side by side (for two to
// five short ones), `.wheel` is the spinning drum, and `.navigationLink`
// pushes a new screen with the list (it needs a NavigationStack). `.inline`
// lists the choices in place. The selection and tags work the same in each.
//
// Run: ./run 60

import SwiftUI

enum Planet: String, CaseIterable, Identifiable {
    case mercury, venus, earth, mars, jupiter
    var id: Self { self }
    var name: String { rawValue.capitalized }
}

public struct Lesson: View {
    // One selection shared by every picker, so you can see them agree.
    @State private var planet = Planet.earth

    public init() {}

    public var body: some View {
        // A navigation stack and a form give the pickers a natural home.
        // Both get lessons of their own (lesson 067 and section 06).
        NavigationStack {
            Form {
                Section("Menu") {
                    Picker("Planet", selection: $planet) { rows }
                        .pickerStyle(.menu)
                }
                Section("Segmented") {
                    Picker("Planet", selection: $planet) { rows }
                        .pickerStyle(.segmented)
                }
                Section("Navigation link") {
                    Picker("Planet", selection: $planet) { rows }
                        .pickerStyle(.navigationLink)
                }
                Section("Wheel") {
                    Picker("Planet", selection: $planet) { rows }
                        .pickerStyle(.wheel)
                }
            }
            .navigationTitle(planet.name)
        }
        .onChange(of: planet) { print("picked \(planet.name)") }
    }

    // The rows, shared by every picker.
    private var rows: some View {
        ForEach(Planet.allCases) { planet in
            Text(planet.name)
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a section with `.pickerStyle(.inline)`. Then add all eight
// planets: which styles still work well with that many choices?
