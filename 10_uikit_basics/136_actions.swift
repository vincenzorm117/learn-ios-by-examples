// 136: Actions: UIAction closures and target-action
//
// A control such as a UIButton tells you about events (a tap, a value
// change) by calling your code. The modern way is a UIAction: a closure.
// The older way, which you will see in most existing code, is target-action:
// you name an object and an @objc method, and UIKit calls it through the
// Objective-C runtime. Both still work; prefer closures in new code.
//
// Run: ./run 136

import UIKit

public final class Lesson: UIViewController {
    private var count = 0
    private let countLabel = UILabel()
    private let logLabel = UILabel()

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        countLabel.font = .monospacedDigitSystemFont(ofSize: 64, weight: .bold)
        countLabel.textAlignment = .center
        logLabel.textColor = .secondaryLabel
        logLabel.textAlignment = .center
        logLabel.numberOfLines = 0

        // 1. A closure, passed when the button is made. The controller owns
        // the button, and the button owns the closure, so capture self
        // weakly to avoid a cycle (learn-swift-by-examples, lesson 126).
        let plus = UIButton(configuration: .filled(), primaryAction: UIAction(title: "Add one") { [weak self] _ in
            self?.change(by: 1, from: "UIAction")
        })

        // 2. addAction attaches a closure for a chosen event. The action's
        // `sender` is the control that sent it.
        let minus = UIButton(configuration: .tinted())
        minus.configuration?.title = "Take one"
        minus.addAction(UIAction { [weak self] action in
            let button = action.sender as? UIButton
            self?.change(by: -1, from: "addAction from \(button?.configuration?.title ?? "?")")
        }, for: .touchUpInside)

        // 3. Target-action: the target is held weakly, so no cycle here.
        let reset = UIButton(configuration: .gray())
        reset.configuration?.title = "Reset"
        reset.addTarget(self, action: #selector(resetTapped(_:)), for: .touchUpInside)

        // A UISwitch sends .valueChanged rather than a tap.
        let toggle = UISwitch()
        toggle.addAction(UIAction { [weak self] action in
            guard let toggle = action.sender as? UISwitch else { return }
            self?.countLabel.textColor = toggle.isOn ? .systemPink : .label
            self?.logLabel.text = "switch is \(toggle.isOn ? "on" : "off")"
        }, for: .valueChanged)

        // #selector needs a method that Objective-C can see, so @objc is
        // required. Without it:
        // reset.addTarget(self, action: #selector(plainMethod), for: .touchUpInside) // ERROR: argument of '#selector' refers to instance method 'plainMethod()' that is not exposed to Objective-C

        let buttons = UIStackView(arrangedSubviews: [plus, minus, reset])
        buttons.spacing = 8
        buttons.distribution = .fillEqually
        let stack = UIStackView(arrangedSubviews: [countLabel, buttons, toggle, logLabel])
        stack.axis = .vertical
        stack.spacing = 24
        stack.alignment = .center
        buttons.widthAnchor.constraint(equalTo: stack.widthAnchor).isActive = true
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        change(by: 0, from: "start")
    }

    private func change(by amount: Int, from source: String) {
        count += amount
        countLabel.text = "\(count)"
        logLabel.text = "last change: \(source)"
        print("count \(count) (\(source))")
    }

    // The target-action method. The sender parameter is optional to write.
    @objc private func resetTapped(_ sender: UIButton) {
        count = 0
        change(by: 0, from: "target-action")
    }

    private func plainMethod() {}
}

// TRY IT: give the reset button a second target for .touchDown that prints
// "pressed". When does it run, compared with .touchUpInside?
