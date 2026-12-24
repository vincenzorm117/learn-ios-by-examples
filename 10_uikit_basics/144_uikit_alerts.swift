// 144: UIAlertController
//
// An alert is a view controller too: a UIAlertController, presented like any
// other (lesson 143). Its preferredStyle is .alert, a box in the middle, or
// .actionSheet, a list of choices from the bottom. Each button is a
// UIAlertAction with a closure; its style marks it as the cancel button or as
// destructive. SwiftUI's .alert and .confirmationDialog are the counterparts.
//
// Run: ./run 144

import UIKit

public final class Lesson: UIViewController {
    private let resultLabel = UILabel()

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        resultLabel.text = "Pick an alert"
        resultLabel.font = .preferredFont(forTextStyle: .title2)
        resultLabel.textAlignment = .center
        resultLabel.numberOfLines = 0

        // A simple alert with one button.
        let simple = UIButton(configuration: .tinted(), primaryAction: UIAction(title: "Simple alert") { [weak self] _ in
            let alert = UIAlertController(title: "Saved", message: "Your note was saved.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in self?.show("OK") })
            self?.present(alert, animated: true)
        })

        // Cancel and destructive. UIKit places the cancel button for you and
        // colors the destructive one red.
        let confirm = UIButton(configuration: .tinted(), primaryAction: UIAction(title: "Delete with confirmation") { [weak self] _ in
            let alert = UIAlertController(title: "Delete this photo?", message: "This can't be undone.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "Cancel", style: .cancel) { _ in self?.show("Cancelled") })
            alert.addAction(UIAlertAction(title: "Delete", style: .destructive) { _ in self?.show("Deleted") })
            self?.present(alert, animated: true)
        })

        // An alert with a text field. Read it in the action's closure.
        let rename = UIButton(configuration: .tinted(), primaryAction: UIAction(title: "Alert with a text field") { [weak self] _ in
            let alert = UIAlertController(title: "Rename", message: nil, preferredStyle: .alert)
            alert.addTextField { field in
                field.placeholder = "New name"
                field.autocapitalizationType = .words
            }
            // [weak alert]: the alert owns this action, so a strong capture
            // would make a cycle.
            alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
            alert.addAction(UIAlertAction(title: "Rename", style: .default) { [weak alert] _ in
                let name = alert?.textFields?.first?.text ?? ""
                self?.show(name.isEmpty ? "No name given" : "Renamed to \(name)")
            })
            self?.present(alert, animated: true)
        })

        // An action sheet. On iPad it appears as a popover, which needs to
        // know what to point at, or the app crashes there.
        let share: UIButton = UIButton(configuration: .tinted())
        share.configuration?.title = "Action sheet"
        share.addAction(UIAction { [weak self, weak share] _ in
            let sheet = UIAlertController(title: "Share photo", message: nil, preferredStyle: .actionSheet)
            for place in ["Messages", "Mail", "Notes"] {
                sheet.addAction(UIAlertAction(title: place, style: .default) { _ in self?.show("Shared to \(place)") })
            }
            sheet.addAction(UIAlertAction(title: "Cancel", style: .cancel))
            sheet.popoverPresentationController?.sourceView = share // used on iPad only
            self?.present(sheet, animated: true)
        }, for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [resultLabel, simple, confirm, rename, share])
        stack.axis = .vertical
        stack.spacing = 14
        stack.setCustomSpacing(32, after: resultLabel)
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
    }

    private func show(_ result: String) {
        resultLabel.text = result
        print("alert result: \(result)")
    }
}

// TRY IT: add a second text field to the rename alert, with
// isSecureTextEntry = true, and show both values.
