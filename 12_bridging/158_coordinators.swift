// 158: Coordinators: UIKit talking back to SwiftUI
//
// updateUIView sends SwiftUI state into a UIKit view. For the other way,
// UIKit uses delegates and target-action, which need an object. That object
// is the coordinator: you make it in makeCoordinator, SwiftUI keeps it for
// the life of the view, and you set it as the delegate. When UIKit calls it,
// it writes to a @Binding, and SwiftUI updates.
//
// Run: ./run 158

import SwiftUI
import UIKit

// A UITextField, for features SwiftUI's TextField lacks: here, limiting the
// length while typing and a clear button.
struct LimitedTextField: UIViewRepresentable {
    @Binding var text: String
    var limit: Int
    var onReturn: () -> Void

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIView(context: Context) -> UITextField {
        let field = UITextField()
        field.borderStyle = .roundedRect
        field.clearButtonMode = .whileEditing
        field.placeholder = "Up to \(limit) characters"
        field.returnKeyType = .done
        field.delegate = context.coordinator // UIKit talks to the coordinator
        // A text field grows to fit its text unless told it may be squeezed.
        field.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        return field
    }

    func updateUIView(_ field: UITextField, context: Context) {
        // Keep the coordinator's copy current: the closure and limit may
        // have changed.
        context.coordinator.parent = self
        if field.text != text {
            field.text = text // only when different, or the cursor jumps
        }
    }

    // Must be a class (an NSObject, for UIKit's delegate protocols).
    final class Coordinator: NSObject, UITextFieldDelegate {
        var parent: LimitedTextField

        init(_ parent: LimitedTextField) {
            self.parent = parent
        }

        // Asked before each edit: say no if the result would be too long.
        func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange,
                       replacementString string: String) -> Bool {
            let current = textField.text ?? ""
            guard let range = Range(range, in: current) else { return false }
            return current.replacingCharacters(in: range, with: string).count <= parent.limit
        }

        // Told after each edit, and also when only the cursor moves; the `if`
        // skips those. Write back to SwiftUI through the binding. (Another
        // way: addTarget for .editingChanged, which fires only on edits.)
        func textFieldDidChangeSelection(_ textField: UITextField) {
            let newText = textField.text ?? ""
            if parent.text != newText {
                parent.text = newText
            }
        }

        func textFieldShouldReturn(_ textField: UITextField) -> Bool {
            textField.resignFirstResponder() // hide the keyboard
            parent.onReturn()
            return true
        }
    }
}

public struct Lesson: View {
    public init() {}

    @State private var name = "Swift"
    @State private var submitted: [String] = []

    public var body: some View {
        Form {
            Section("UIKit text field") {
                LimitedTextField(text: $name, limit: 12) {
                    submitted.append(name)
                    print("returned with '\(name)'")
                }
            }
            Section("SwiftUI sees") {
                LabeledContent("Text", value: name)
                LabeledContent("Length", value: "\(name.count) of 12")
                // Changing the state from SwiftUI updates the UIKit field.
                Button("Reset to \"Swift\"") { name = "Swift" }
            }
            Section("Submitted with Return") {
                ForEach(submitted.indices, id: \.self) { Text(submitted[$0]) }
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a `var uppercase: Bool` property, and in the delegate method
// turn whatever is typed into capitals.
