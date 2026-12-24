// 142: UINavigationController
//
// A UINavigationController keeps a stack of view controllers and shows the
// top one, with a navigation bar and a back button. pushViewController adds
// a screen; the back button pops it. Each controller sets its own title and
// bar buttons through its `navigationItem`. Here the lesson holds the
// navigation controller as a child view controller: a controller whose view
// sits inside ours. SwiftUI's NavigationStack is the counterpart.
//
// Run: ./run 142

import UIKit

public final class Lesson: UIViewController {
    public override func viewDidLoad() {
        super.viewDidLoad()
        let navigation = UINavigationController(rootViewController: MenuController())
        navigation.navigationBar.prefersLargeTitles = true

        // The three steps to embed a child controller. Skipping addChild
        // would show the view, but the child would miss lifecycle calls,
        // rotation and the safe area.
        addChild(navigation)
        navigation.view.frame = view.bounds
        navigation.view.autoresizingMask = [.flexibleWidth, .flexibleHeight] // follow our size
        view.addSubview(navigation.view)
        navigation.didMove(toParent: self)

        print("stack: \(navigation.viewControllers.map { $0.title ?? "?" })")
    }
}

// The first screen: a menu of colors to push.
final class MenuController: UIViewController {
    private let colors: [(name: String, color: UIColor)] = [
        ("Red", .systemRed), ("Green", .systemGreen), ("Blue", .systemBlue),
    ]

    override init(nibName: String?, bundle: Bundle?) {
        super.init(nibName: nibName, bundle: bundle)
        title = "Colors" // shown in the bar, and as the back button on the next screen
    }
    required init?(coder: NSCoder) { fatalError("not used") }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGroupedBackground

        let buttons = colors.map { item in
            UIButton(configuration: .filled(), primaryAction: UIAction(title: "Push \(item.name)") { [weak self] _ in
                let detail = ColorController(name: item.name, color: item.color, depth: 1)
                // navigationController is set on every controller in the stack.
                self?.navigationController?.pushViewController(detail, animated: true)
            })
        }
        let stack = UIStackView(arrangedSubviews: buttons)
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
    }
}

// A pushed screen. It can push more of itself, or pop back to the start.
final class ColorController: UIViewController {
    private let color: UIColor
    private let depth: Int

    init(name: String, color: UIColor, depth: Int) {
        self.color = color
        self.depth = depth
        super.init(nibName: nil, bundle: nil)
        title = "\(name) \(depth)"
        // Only on this screen: a small title, and a bar button on the right.
        navigationItem.largeTitleDisplayMode = .never
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Start", primaryAction: UIAction { [weak self] _ in
            self?.navigationController?.popToRootViewController(animated: true)
        })
    }
    required init?(coder: NSCoder) { fatalError("not used") }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = color.withAlphaComponent(0.25)
        let deeper = UIButton(configuration: .filled(), primaryAction: UIAction(title: "Push deeper") { [weak self] _ in
            guard let self else { return }
            let next = ColorController(name: title?.components(separatedBy: " ").first ?? "",
                                       color: color, depth: depth + 1)
            navigationController?.pushViewController(next, animated: true)
        })
        deeper.configuration?.baseBackgroundColor = color
        deeper.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(deeper)
        NSLayoutConstraint.activate([
            deeper.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            deeper.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])
    }

    // Lifecycle calls (lesson 130) arrive as screens are pushed and popped.
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        print("appeared: \(title ?? ""), stack depth \(navigationController?.viewControllers.count ?? 0)")
    }
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        // isMovingFromParent is true when this screen was popped off.
        print("disappeared: \(title ?? "")\(isMovingFromParent ? " (popped)" : " (covered)")")
    }
}

// TRY IT: add a left bar button to ColorController that pops one screen with
// navigationController?.popViewController(animated: true). Then swipe from the
// left edge: that pops too, for free.
