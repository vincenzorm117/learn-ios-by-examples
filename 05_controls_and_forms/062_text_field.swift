// 062: TextField
//
// A TextField edits a String through a binding. The first argument is the
// placeholder shown while it is empty. `axis: .vertical` lets it grow onto
// more lines. With `value:` and `format:` it edits a number instead, and
// updates the number when editing ends. `.textFieldStyle` picks the look:
// `.roundedBorder` draws a box, `.plain` draws nothing.
//
// Run: ./run 62

import SwiftUI

public struct Lesson: View {
    @State private var name = ""
    @State private var bio = "Likes hiking and tea."
    @State private var age = 30
    @State private var price = 4.5
    @State private var query = ""

    public init() {}

    public var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            TextField("Your name", text: $name)
                .textFieldStyle(.roundedBorder)

            // Grows from 2 up to 5 lines as you type, then scrolls.
            TextField("About you", text: $bio, axis: .vertical)
                .lineLimit(2...5)
                .textFieldStyle(.roundedBorder)

            // Numbers: the text is parsed when editing ends. Bad input is
            // dropped and the old value comes back. `text:` needs a String.
            // TextField("Age", text: $age) // ERROR: cannot convert value of type 'Binding<Int>' to expected argument type 'Binding<String>'
            HStack {
                Text("Age")
                TextField("Age", value: $age, format: .number)
                    .textFieldStyle(.roundedBorder)
                    .frame(width: 80)
            }
            HStack {
                Text("Price")
                TextField("Price", value: $price, format: .currency(code: "EUR"))
                    .textFieldStyle(.roundedBorder)
                    .frame(width: 120)
            }

            // A plain field, with a style of your own around it.
            TextField("Search", text: $query)
                .textFieldStyle(.plain)
                .padding(10)
                .background(.fill.tertiary, in: .capsule)

            Divider()
            Text("Hello, \(name.isEmpty ? "stranger" : name)! Age \(age), price \(price, format: .currency(code: "EUR")).")
            Text("Bio: \(bio.count) characters").foregroundStyle(.secondary)
        }
        .padding()
        .onChange(of: name) { print("name: \"\(name)\"") }
        .onChange(of: age) { print("age: \(age)") }
    }
}

#Preview {
    Lesson()
}

// TRY IT: type "abc" into the Age field and tap another field. What happens
// to the text, and to `age`?
