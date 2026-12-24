// 063: Keyboards and submit
//
// Help people type by asking for the right keyboard. `.keyboardType` picks
// the layout (email, numbers, phone). `.textContentType` tells iOS what the
// field holds, so it can offer AutoFill. `.textInputAutocapitalization` and
// `.autocorrectionDisabled` stop iOS "fixing" emails and user names.
// `.submitLabel` names the Return key, and `.onSubmit` runs when it is pressed.
//
// Run: ./run 63

import SwiftUI

public struct Lesson: View {
    enum Field: Hashable { case email, phone, amount, code }

    @State private var email = ""
    @State private var phone = ""
    @State private var amount = ""
    @State private var code = ""
    @State private var status = "Fill in the fields and press Return."
    @FocusState private var focus: Field?

    public init() {}

    public var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            TextField("Email", text: $email)
                .keyboardType(.emailAddress)        // has @ and . keys
                .textContentType(.emailAddress)     // offers saved addresses
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .submitLabel(.next)                 // Return key says "next"
                .focused($focus, equals: .email)
                .onSubmit { focus = .phone }

            TextField("Phone", text: $phone)
                .keyboardType(.phonePad)            // digits only, no Return key
                .textContentType(.telephoneNumber)
                .focused($focus, equals: .phone)

            TextField("Amount", text: $amount)
                .keyboardType(.decimalPad)          // digits and a decimal point
                .focused($focus, equals: .amount)

            TextField("Promo code", text: $code)
                .textInputAutocapitalization(.characters)
                .autocorrectionDisabled()
                .submitLabel(.go)
                .focused($focus, equals: .code)
                .onSubmit(send)

            // Pads have no Return key, so give people a way onwards.
            Button("Send", action: send)
                .buttonStyle(.borderedProminent)

            Text(status).foregroundStyle(.secondary)
        }
        .textFieldStyle(.roundedBorder)
        .padding()
        .onAppear { focus = .email } // show the email keyboard at once
    }

    private func send() {
        focus = nil
        status = "Sent: \(email), \(phone), \(amount), \(code)"
        print(status)
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a "Website" field with `.keyboardType(.URL)` and
// `.textContentType(.URL)`. Tap each field and compare the keyboards. (If no
// keyboard appears in the Simulator, press Command-K.)
