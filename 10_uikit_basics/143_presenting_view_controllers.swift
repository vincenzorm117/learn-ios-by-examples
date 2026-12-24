// 143: Presenting view controllers
//
// Pushing (lesson 142) moves forward through a stack. Presenting shows a
// screen over the current one for a separate task, such as composing or
// settings, until it is dismissed. Its modalPresentationStyle picks the
// look: a sheet by default, or full screen. A sheet's
// sheetPresentationController sets its detents: the heights it can rest at.
// SwiftUI's .sheet and .presentationDetents do the same.
//
// Run: ./run 143

import UIKit

public final class Lesson: UIViewController {
    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        let title = UILabel()
        title.text = "Present a screen"
        title.font = .preferredFont(forTextStyle: .largeTitle)

        // The default: a page sheet. The screen behind shrinks back a little.
        let sheet = button("Page sheet") { [weak self] in
            self?.present(Panel(text: "A page sheet. Swipe down to dismiss."), animated: true)
        }

        // Detents: rest at half height first, and let the user drag it up.
        let detents = button("Half-height sheet") { [weak self] in
            let panel = Panel(text: "Drag the grabber to go between medium and large.")
            if let sheet = panel.sheetPresentationController {
                sheet.detents = [.medium(), .large()]
                sheet.prefersGrabberVisible = true
                sheet.prefersScrollingExpandsWhenScrolledToEdge = false
            }
            self?.present(panel, animated: true)
        }

        // A custom detent: a fixed height worked out in a closure.
        let small = button("Small custom sheet") { [weak self] in
            let panel = Panel(text: "A custom detent, 200 points tall.")
            panel.sheetPresentationController?.detents = [.custom { _ in 200 }]
            self?.present(panel, animated: true)
        }

        // Full screen covers everything, so it must offer its own way out.
        let full = button("Full screen") { [weak self] in
            let panel = Panel(text: "Full screen: there is no swipe to dismiss, so use the Close button.")
            panel.modalPresentationStyle = .fullScreen
            self?.present(panel, animated: true)
        }

        // isModalInPresentation stops the swipe, for example while a form
        // has unsaved changes.
        let locked = button("Sheet that can't be swiped away") { [weak self] in
            let panel = Panel(text: "Swiping down does nothing. Use Close.")
            panel.isModalInPresentation = true
            self?.present(panel, animated: true)
        }

        let stack = UIStackView(arrangedSubviews: [title, sheet, detents, small, full, locked])
        stack.axis = .vertical
        stack.spacing = 14
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
    }

    private func button(_ title: String, _ handler: @escaping () -> Void) -> UIButton {
        UIButton(configuration: .tinted(), primaryAction: UIAction(title: title) { _ in handler() })
    }
}

// The presented screen: some text and a Close button.
final class Panel: UIViewController {
    private let text: String

    init(text: String) {
        self.text = text
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) { fatalError("not used") }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .secondarySystemBackground
        let label = UILabel()
        label.text = text
        label.numberOfLines = 0
        label.textAlignment = .center
        // A presented controller dismisses itself. (Strictly, dismiss asks the
        // presenting controller to do it, which UIKit handles for you.)
        let close = UIButton(configuration: .filled(), primaryAction: UIAction(title: "Close") { [weak self] _ in
            self?.dismiss(animated: true)
        })
        let stack = UIStackView(arrangedSubviews: [label, close])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        // presentingViewController is the controller that presented this one.
        // Here it is the host app's SwiftUI controller, not Lesson: UIKit
        // presents from the controller at the root of the screen.
        let presenter = presentingViewController.map { "\(type(of: $0))".prefix { $0 != "<" } } ?? "nothing"
        print("presented by \(presenter), full screen: \(modalPresentationStyle == .fullScreen)")
    }
}

// TRY IT: present a UINavigationController(rootViewController: Panel(...)),
// so the sheet has a navigation bar of its own and can push screens.
