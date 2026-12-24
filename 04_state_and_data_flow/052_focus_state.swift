// 052: @FocusState: which field has the keyboard
//
// `@FocusState` tracks which control has focus, so code can move the cursor
// and show or hide the keyboard. Use a Bool for one field, or an optional
// enum for several: `.focused($focus, equals: .email)` ties a field to a case,
// and setting `focus` to nil dismisses the keyboard. In UIKit this is
// `becomeFirstResponder()` and `resignFirstResponder()`.
//
// Run: ./run 52

import SwiftUI

public struct Lesson: View {
    enum Field: Hashable {
        case name, email, city
    }

    @State private var name = ""
    @State private var email = ""
    @State private var city = ""
    // nil means no field has focus.
    @FocusState private var focus: Field?
    // Without the ?, there is no value for "nothing focused". Only Bool works
    // without it.
    // @FocusState private var wrong: Field // ERROR: initializer 'init()' requires the types 'Lesson.Field' and 'Bool' be equivalent

    public init() {}

    public var body: some View {
        VStack(spacing: 16) {
            TextField("Name", text: $name)
                .focused($focus, equals: .name)
            TextField("Email", text: $email)
                .focused($focus, equals: .email)
            TextField("City", text: $city)
                .focused($focus, equals: .city)

            Text("Focus: \(focus.map { "\($0)" } ?? "none")")
                .foregroundStyle(.secondary)

            HStack {
                Button("Next field") { focus = next(after: focus) }
                Button("Done") { focus = nil } // hides the keyboard
            }
            .buttonStyle(.bordered)
        }
        .textFieldStyle(.roundedBorder)
        .padding()
        // Focus the first field when the screen opens.
        .onAppear { focus = .name }
        .onChange(of: focus) { print("focus is now \(focus.map { "\($0)" } ?? "none")") }
    }

    private func next(after field: Field?) -> Field? {
        switch field {
        case .name: .email
        case .email: .city
        case .city, nil: .name
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a Bool `@FocusState` for a single "Notes" field, and a button
// that focuses it.
