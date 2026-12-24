// 129: View controllers
//
// UIKit is the framework iOS apps were built with before SwiftUI, and it still
// sits underneath it. A UIViewController owns one screen: a tree of UIViews
// (its `view`) plus the code that runs it. Unlike a SwiftUI view, it is a
// class: one object that lives as long as the screen and changes its views in
// place. Here the lesson builds its screen in code, with no storyboard.
//
// Run: ./run 129

import UIKit

// `public` because the host app, another module, makes this class. It writes
// `Lesson()`, which uses the init() a UIViewController inherits.
public final class Lesson: UIViewController {
    // Plain stored properties: the controller keeps its views between updates.
    private let titleLabel = UILabel()
    private let detailLabel = UILabel()

    // UIKit calls viewDidLoad once, after it has made `view` and before the
    // screen appears. This is where a controller builds its views.
    public override func viewDidLoad() {
        super.viewDidLoad() // always let UIViewController do its own work first
        view.backgroundColor = .systemBackground

        titleLabel.text = "Hello, UIKit!"
        titleLabel.font = .preferredFont(forTextStyle: .largeTitle)

        detailLabel.text = """
            This screen is a UIViewController.
            The host app wraps it in a \
            UIViewControllerRepresentable, so SwiftUI can show it.
            """
        detailLabel.numberOfLines = 0 // as many lines as it needs
        detailLabel.textAlignment = .center
        detailLabel.textColor = .secondaryLabel

        // A UIStackView lines its views up (lesson 134), and the constraints
        // below center it (lesson 133). Take them on trust for now.
        let stack = UIStackView(arrangedSubviews: [titleLabel, detailLabel])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack) // a view shows only once it is in the tree

        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])

        print("viewDidLoad: \(view.subviews.count) subview, controller is a \(type(of: self))")
    }

    // A subclass method that replaces one from UIViewController must say
    // `override`, so a typo or a changed name in UIKit is caught.
    // public func viewWillAppear(_ animated: Bool) {} // ERROR: overriding declaration requires an 'override' keyword
}

// The host app's side, in Catalog/Catalog.swift (made by make-catalog.swift):
//
//     struct ControllerScreen<C: UIViewController>: UIViewControllerRepresentable {
//         let make: @MainActor () -> C
//         func makeUIViewController(context: Context) -> C { make() }
//         func updateUIViewController(_ controller: C, context: Context) {}
//     }
//
// In an app with no SwiftUI at all, the scene delegate would instead set
// `window.rootViewController = Lesson()`. Section 12 covers mixing the two.

// TRY IT: add a third label that shows `view.bounds.width`, set in
// viewDidLoad. Rotate the Simulator (Command-Right Arrow): does it change?
// Lesson 130 shows which methods run again.
