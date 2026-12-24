// 137: UITextField and the keyboard
//
// A UITextField edits one line of text. Its properties choose the keyboard
// (email, numbers) and the return key. Its delegate, an object you supply,
// is asked about each change and about the return key. The keyboard covers
// the bottom of the screen, so pin bottom content to `keyboardLayoutGuide`,
// which moves up and down with it. In the Simulator, press Command-K if the
// on-screen keyboard doesn't appear.
//
// Run: ./run 137

import UIKit

// The controller is the delegate: it adopts UITextFieldDelegate and gets the
// calls it implements. A delegate is how many UIKit views ask questions.
public final class Lesson: UIViewController, UITextFieldDelegate {
    private let nameField = UITextField()
    private let codeField = UITextField()
    private let statusLabel = UILabel()

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        nameField.placeholder = "Your name"
        nameField.borderStyle = .roundedRect
        nameField.autocapitalizationType = .words
        nameField.returnKeyType = .next
        nameField.clearButtonMode = .whileEditing
        nameField.delegate = self

        codeField.placeholder = "Code: up to 4 digits"
        codeField.borderStyle = .roundedRect
        codeField.keyboardType = .numberPad
        codeField.delegate = self

        // .editingChanged runs after every change, like SwiftUI's onChange.
        for field in [nameField, codeField] {
            field.addAction(UIAction { [weak self] _ in self?.updateStatus() }, for: .editingChanged)
        }

        statusLabel.numberOfLines = 0
        statusLabel.textColor = .secondaryLabel

        let stack = UIStackView(arrangedSubviews: [nameField, codeField, statusLabel])
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        // A bar that rides on top of the keyboard.
        let done = UIButton(configuration: .filled(), primaryAction: UIAction(title: "Done") { [weak self] _ in
            // endEditing makes whichever field is active resign, which hides
            // the keyboard.
            self?.view.endEditing(true)
        })
        done.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(done)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
            done.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            done.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
            // With the keyboard hidden, the guide's top is the safe area's
            // bottom; with it showing, the keyboard's top.
            done.bottomAnchor.constraint(equalTo: view.keyboardLayoutGuide.topAnchor, constant: -12),
        ])
        updateStatus()
    }

    private func updateStatus() {
        let name = nameField.text ?? ""
        let code = codeField.text ?? ""
        statusLabel.text = "Name: \(name.isEmpty ? "(empty)" : name)\nCode: \(code.isEmpty ? "(empty)" : code)"
    }

    // MARK: UITextFieldDelegate

    // The return key. Move from the name to the code field.
    public func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField === nameField {
            codeField.becomeFirstResponder() // the "first responder" gets the keyboard
        }
        return true
    }

    // Asked before each change. Return false to refuse it: here the code
    // field takes only digits, and at most 4. This catches pasted text too.
    public func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange,
                          replacementString string: String) -> Bool {
        guard textField === codeField else { return true }
        let current = textField.text ?? ""
        guard let swiftRange = Range(range, in: current) else { return false }
        let proposed = current.replacingCharacters(in: swiftRange, with: string)
        let allowed = proposed.count <= 4 && proposed.allSatisfy(\.isNumber)
        if !allowed { print("refused \"\(string)\"") }
        return allowed
    }

    public func textFieldDidBeginEditing(_ textField: UITextField) {
        print("editing \(textField.placeholder ?? "")")
    }
}

// TRY IT: make the name field's return key say "Done" when the code field is
// already filled in. (Set returnKeyType before the field becomes active.)
