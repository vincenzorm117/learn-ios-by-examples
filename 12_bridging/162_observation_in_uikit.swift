// 162: Observation in UIKit
//
// Since iOS 26, UIKit tracks @Observable models the way SwiftUI does. Read a
// model's properties inside updateProperties() (a new method on views and
// view controllers, called just before layout) or layoutSubviews(), and
// UIKit remembers what you read. When any of it changes, UIKit calls the
// method again by itself: no didSet, notifications or setNeedsLayout().
// Watch the terminal: each change prints one update.
//
// Run: ./run 162

import Observation
import UIKit

@MainActor
@Observable
final class Stopwatch {
    var tenths = 0
    var isRunning = false
    let goal = 100 // ten seconds

    var progress: Double { min(1, Double(tenths) / Double(goal)) }
}

// A view that draws a bar from the model in layoutSubviews. Because it reads
// model.progress there, a change to tenths lays it out again.
final class ProgressBar: UIView {
    let model: Stopwatch
    private let fill = UIView()

    init(model: Stopwatch) {
        self.model = model
        super.init(frame: .zero)
        backgroundColor = .systemFill
        layer.cornerRadius = 8
        clipsToBounds = true
        fill.backgroundColor = .systemGreen
        addSubview(fill)
    }

    required init?(coder: NSCoder) { fatalError("not used") }

    override func layoutSubviews() {
        super.layoutSubviews()
        fill.frame = CGRect(x: 0, y: 0, width: bounds.width * model.progress, height: bounds.height)
    }
}

public final class Lesson: UIViewController {
    private let model = Stopwatch()
    private let timeLabel = UILabel()
    private let startButton = UIButton(configuration: .borderedProminent())
    private var updates = 0
    private var ticker: Task<Void, Never>?

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        timeLabel.font = .monospacedDigitSystemFont(ofSize: 64, weight: .semibold)
        timeLabel.textAlignment = .center

        // The buttons change only the model. Nothing here touches the label.
        startButton.addAction(UIAction { [model] _ in model.isRunning.toggle() }, for: .primaryActionTriggered)
        let resetButton = UIButton(configuration: .gray(), primaryAction: UIAction(title: "Reset") { [model] _ in
            model.tenths = 0
        })

        let bar = ProgressBar(model: model)
        bar.heightAnchor.constraint(equalToConstant: 16).isActive = true

        let note = UILabel()
        note.text = "The label, button title and bar update themselves from the model."
        note.numberOfLines = 0
        note.font = .preferredFont(forTextStyle: .footnote)
        note.textColor = .secondaryLabel
        note.textAlignment = .center

        let buttons = UIStackView(arrangedSubviews: [startButton, resetButton])
        buttons.spacing = 12
        buttons.distribution = .fillEqually
        let stack = UIStackView(arrangedSubviews: [timeLabel, bar, buttons, note])
        stack.axis = .vertical
        stack.spacing = 24
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])

        model.isRunning = true // start straight away, so there is something to see
    }

    // A loop that ticks while running. It, too, only changes the model. It
    // starts each time the screen appears and stops when it goes away, so
    // coming back to the screen starts it again.
    public override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        ticker = Task { [model] in
            while !Task.isCancelled {
                try? await Task.sleep(for: .milliseconds(100))
                if model.isRunning && model.tenths < model.goal { model.tenths += 1 }
            }
        }
    }

    // Called before the next layout pass, and again whenever an observable
    // property read in here changes.
    // It replaces UIKit's own version, so it needs `override`:
    // func updateProperties() {} // ERROR: overriding declaration requires an 'override' keyword
    public override func updateProperties() {
        super.updateProperties()
        updates += 1
        timeLabel.text = String(format: "%d.%d s", model.tenths / 10, model.tenths % 10)
        startButton.configuration?.title = model.isRunning ? "Pause" : "Start"
        if updates % 10 == 1 { print("updateProperties #\(updates): tenths = \(model.tenths)") }
    }

    public override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        ticker?.cancel()
    }
}

// Before iOS 26 the same screen needed a didSet on the model, a delegate or
// a Combine publisher to call back into the view controller. With iOS 18 the
// tracking existed but had to be turned on with the Info.plist key
// UIObservationTrackingEnabled; from iOS 26 it is on by default.
//
// updateProperties() is the place for content (text, colours, images);
// layoutSubviews() for sizes and positions. You can still ask for an update
// by hand with setNeedsUpdateProperties().

// TRY IT: make the bar turn orange after five seconds by setting
// fill.backgroundColor in updateProperties from the model. (Colour is
// content, so it belongs there, not in layoutSubviews.)
