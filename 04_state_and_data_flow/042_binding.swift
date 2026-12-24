// 042: @Binding: sharing state with a child view
//
// State has one owner. A child view that needs to change it gets a binding:
// a two-way link to the owner's value, not a copy. Write `$name` to make a
// binding from @State, and `@Binding var name` in the child to receive one.
// It is like passing an `inout` parameter that lasts (learn-swift-by-examples,
// lesson 098).
//
// Run: ./run 42

import SwiftUI

// A reusable control. It doesn't own the value, so it has no @State.
struct LightSwitch: View {
    let room: String
    @Binding var isOn: Bool

    var body: some View {
        Button {
            isOn.toggle() // changes the owner's @State
        } label: {
            Label(room, systemImage: isOn ? "lightbulb.fill" : "lightbulb")
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .buttonStyle(.bordered)
        .tint(isOn ? .yellow : .gray)
    }
}

public struct Lesson: View {
    // The parent owns the truth.
    @State private var kitchen = true
    @State private var hall = false

    public init() {}

    public var body: some View {
        let _ = print("kitchen: \(kitchen), hall: \(hall)")

        VStack(spacing: 16) {
            Text("\(kitchen && hall ? 2 : kitchen || hall ? 1 : 0) of 2 lights on")
                .font(.title2)

            // `$kitchen` is a Binding<Bool>.
            LightSwitch(room: "Kitchen", isOn: $kitchen)
            LightSwitch(room: "Hall", isOn: $hall)

            // Built-in controls take bindings too. Both change the same value.
            // (Toggle and the other controls get their own lessons in section 05.)
            Toggle("Kitchen (again)", isOn: $kitchen)

            // Without the $ you pass the Bool itself, a copy that can't change.
            // LightSwitch(room: "Porch", isOn: hall) // ERROR: cannot convert value of type 'Bool' to expected argument type 'Binding<Bool>'

            // A binding that never changes, handy for previews and tests.
            LightSwitch(room: "Garden (always on)", isOn: .constant(true))
        }
        .padding()
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a "Lights off" button to Lesson that sets both to false. The
// switches update by themselves. Why?
