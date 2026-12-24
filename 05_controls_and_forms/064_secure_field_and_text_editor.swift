// 064: SecureField and TextEditor
//
// A SecureField is a TextField that hides what is typed, for passwords. It
// has no built-in "show" button, so a common pattern swaps it for a TextField
// when the user asks. A TextEditor edits long, multi-line text, such as a
// note, and scrolls by itself. In UIKit these are a UITextField with
// `isSecureTextEntry` and a UITextView.
//
// Run: ./run 64

import SwiftUI

public struct Lesson: View {
    @State private var password = ""
    @State private var showPassword = false
    @State private var note = "Dear diary,\n\nToday I learned about TextEditor."
    private let noteLimit = 200

    public init() {}

    public var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Password").font(.headline)
            HStack {
                // Both bind to the same String, so nothing is lost on a swap.
                Group {
                    if showPassword {
                        TextField("Password", text: $password)
                    } else {
                        SecureField("Password", text: $password)
                    }
                }
                .textContentType(.password) // lets iOS offer saved passwords
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()

                Button(showPassword ? "Hide" : "Show",
                       systemImage: showPassword ? "eye.slash" : "eye") {
                    showPassword.toggle()
                }
                .labelStyle(.iconOnly)
            }
            .textFieldStyle(.roundedBorder)
            Text("\(password.count) characters")
                .font(.caption)
                .foregroundStyle(.secondary)

            Text("Note").font(.headline)
            TextEditor(text: $note)
                .scrollContentBackground(.hidden) // so our background shows
                .padding(8)
                .background(.fill.tertiary, in: .rect(cornerRadius: 10))
                .frame(height: 200)
            // A TextEditor has no limit or placeholder of its own: add them.
            Text("\(note.count) / \(noteLimit)")
                .font(.caption.monospacedDigit())
                .foregroundStyle(note.count > noteLimit ? .red : .secondary)
                .frame(maxWidth: .infinity, alignment: .trailing)
        }
        .padding()
        .onChange(of: showPassword) { print("password shown: \(showPassword)") }
    }
}

#Preview {
    Lesson()
}

// TRY IT: stop the note growing past the limit in onChange, by cutting it
// back with `String(note.prefix(noteLimit))`.
