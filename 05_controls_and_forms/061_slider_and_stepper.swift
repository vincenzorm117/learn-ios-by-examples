// 061: Slider and Stepper
//
// A Slider picks a number from a range by dragging; a Stepper changes one
// step at a time with - and + buttons. Both take a binding, a range and an
// optional step. A Slider needs a floating-point value (Double), a Stepper
// can use Int. `onEditingChanged` tells you when the drag starts and ends,
// for work that should wait until the user lets go.
//
// Run: ./run 61

import SwiftUI

public struct Lesson: View {
    @State private var brightness = 0.6
    @State private var temperature = 21.0
    @State private var guests = 2
    @State private var isDragging = false

    public init() {}

    public var body: some View {
        VStack(alignment: .leading, spacing: 28) {
            // A plain slider, 0...1 by default, with icons at each end.
            VStack(alignment: .leading) {
                Text("Brightness \(brightness, format: .percent.precision(.fractionLength(0)))")
                Slider(value: $brightness) {
                    Text("Brightness") // read by VoiceOver
                } minimumValueLabel: {
                    Image(systemName: "sun.min")
                } maximumValueLabel: {
                    Image(systemName: "sun.max.fill")
                }
            }

            // A range, a step, and a callback for the start and end of a drag.
            VStack(alignment: .leading) {
                Text("Thermostat \(temperature, format: .number.precision(.fractionLength(1))) °C")
                    .foregroundStyle(isDragging ? .orange : .primary)
                Slider(value: $temperature, in: 15...30, step: 0.5) { editing in
                    isDragging = editing
                    if !editing { print("set the heating to \(temperature)") }
                }
            }

            // A stepper with a range: the - or + button disables at the ends.
            Stepper("Guests: \(guests)", value: $guests, in: 1...8)
            // A Slider can't drive an Int: convert with a Binding, or use Double.
            // Slider(value: $guests, in: 1...8) // ERROR: requires that 'Int' conform to 'BinaryFloatingPoint'

            // Steppers can also run your own code for each press.
            Stepper("Warmer or cooler") {
                temperature = min(temperature + 0.5, 30)
            } onDecrement: {
                temperature = max(temperature - 0.5, 15)
            }
        }
        .padding()
        .opacity(0.4 + brightness * 0.6)
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a Stepper for the brightness that moves it by 0.1 at a time,
// with `step:`. How do the slider and the stepper stay in agreement?
