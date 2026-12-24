// 070: Validation
//
// Check input as the user types and say what is wrong, next to the field.
// Keep the rules in plain code (here a struct) rather than in the view: they
// are easy to read and to test (see this section's quiz), and the view just
// shows the result. Show a message only once a field has been touched, and
// disable the submit button until everything is valid.
//
// Run: ./run 70

import SwiftUI

// The data and its rules, with no SwiftUI in sight.
struct SignUp {
    var username = ""
    var email = ""
    var password = ""
    var age = 18
    var acceptsTerms = false

    var usernameError: String? {
        let name = username.trimmingCharacters(in: .whitespaces)
        if name.count < 3 { return "At least 3 characters" }
        if !name.allSatisfy({ $0.isLetter || $0.isNumber }) { return "Letters and digits only" }
        return nil
    }

    var emailError: String? {
        // A simple check; the only real test is sending an email.
        let parts = email.split(separator: "@")
        if parts.count != 2 || !parts[1].contains(".") { return "Not an email address" }
        return nil
    }

    var passwordError: String? {
        if password.count < 8 { return "At least 8 characters" }
        if !password.contains(where: \.isNumber) { return "Include a digit" }
        return nil
    }

    var ageError: String? {
        age < 13 ? "You must be 13 or older" : nil
    }

    var isValid: Bool {
        [usernameError, emailError, passwordError, ageError].allSatisfy { $0 == nil } && acceptsTerms
    }
}

// A field with its error underneath, shown only after the first edit.
struct ValidatedField<Field: View>: View {
    let value: String   // watched, to know when the user has typed
    let error: String?
    @ViewBuilder let field: Field
    @State private var touched = false

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            field.onChange(of: value) { touched = true }
            if touched, let error {
                Label(error, systemImage: "exclamationmark.circle")
                    .font(.caption)
                    .foregroundStyle(.red)
            }
        }
    }
}

public struct Lesson: View {
    @State private var form = SignUp()
    @State private var message = ""

    public init() {}

    public var body: some View {
        NavigationStack {
            Form {
                Section("Account") {
                    ValidatedField(value: form.username, error: form.usernameError) {
                        TextField("Username", text: $form.username)
                            .textInputAutocapitalization(.never)
                    }
                    ValidatedField(value: form.email, error: form.emailError) {
                        TextField("Email", text: $form.email)
                            .keyboardType(.emailAddress)
                            .textInputAutocapitalization(.never)
                    }
                    ValidatedField(value: form.password, error: form.passwordError) {
                        SecureField("Password", text: $form.password)
                    }
                }
                Section {
                    Stepper("Age: \(form.age)", value: $form.age, in: 1...120)
                    if let error = form.ageError {
                        Text(error).foregroundStyle(.red)
                    }
                    Toggle("I accept the terms", isOn: $form.acceptsTerms)
                }
                Section {
                    Button("Create account") {
                        message = "Welcome, \(form.username)!"
                        print(message)
                    }
                    .disabled(!form.isValid) // no way to submit bad data
                } footer: {
                    Text(message.isEmpty ? "Every field must be valid first." : message)
                }
            }
            .navigationTitle("Sign up")
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a "Confirm password" field whose error says "Passwords don't
// match". Put the rule in SignUp, next to the others.
