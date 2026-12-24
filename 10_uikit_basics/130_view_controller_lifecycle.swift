// 130: The view controller lifecycle
//
// UIKit calls a controller's methods at fixed moments: once when its view is
// made, then each time the screen appears, is laid out, or goes away. Each
// method has a job. Build views in viewDidLoad, refresh data in
// viewWillAppear, and read sizes once layout has run. Watch the terminal: the
// order is printed there. SwiftUI's nearest match is onAppear and onDisappear.
//
// Run: ./run 130

import UIKit

public final class Lesson: UIViewController {
    private let logView = UITextView()
    private var lines: [String] = []

    // Write a step to the terminal and to the screen.
    private func log(_ text: String) {
        print(text)
        lines.append("\(lines.count + 1). \(text)")
        // isViewLoaded: touching `view` here before it exists would load it
        // too early, and change the order we are trying to watch.
        if isViewLoaded {
            logView.text = lines.joined(separator: "\n")
        }
    }

    // 1. The object is made. There is no view yet.
    public override init(nibName: String?, bundle: Bundle?) {
        super.init(nibName: nibName, bundle: bundle)
        log("init")
    }

    // Needed by any subclass that has its own init, for storyboards.
    required init?(coder: NSCoder) {
        fatalError("not used: this lesson is built in code")
    }

    // 2. UIKit needs the view. Override loadView only to supply a different
    // root view; most controllers leave it alone and use viewDidLoad.
    public override func loadView() {
        // Apple's rule: a custom loadView builds the view itself and does not
        // call super. This one calls super only so it can log the step and
        // still get UIKit's plain view.
        super.loadView()
        log("loadView")
    }

    // 3. Once, after the view exists. Build the screen here.
    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        logView.isEditable = false
        logView.font = .monospacedSystemFont(ofSize: 17, weight: .regular)
        logView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(logView)
        NSLayoutConstraint.activate([
            logView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            logView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            logView.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            logView.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])
        log("viewDidLoad, width \(Int(view.bounds.width))")
    }

    // 4. Each time the screen is about to show.
    public override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        log("viewWillAppear")
    }

    // 5. The view is in the window and has its real size and safe area. This
    // is the best place for work that depends on them.
    public override func viewIsAppearing(_ animated: Bool) {
        super.viewIsAppearing(animated)
        log("viewIsAppearing, width \(Int(view.bounds.width))")
    }

    // 6 and 7. Around each layout pass. These can run many times, so keep
    // them cheap. (This lesson logs only the first two, to keep the list
    // short.)
    private var layoutPasses = 0
    public override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        if layoutPasses < 2 { log("viewWillLayoutSubviews") }
    }
    public override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if layoutPasses < 2 { log("viewDidLayoutSubviews") }
        layoutPasses += 1
    }

    // 8. The screen is fully on. Start animations or timers here.
    public override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        log("viewDidAppear")
    }

    // When the screen goes away (a pop, a dismiss), these two run in turn.
    // Stop timers here. You see them in lesson 142, after a pop.
    public override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        log("viewWillDisappear")
    }
    public override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        log("viewDidDisappear")
    }
}

// TRY IT: rotate the Simulator (Command-Right Arrow). Which methods run again,
// and which do not?
