// 133: Auto Layout with anchors
//
// Setting frames by hand means doing the sums again for every screen size.
// Auto Layout lets you state rules instead ("this edge is 20 points from that
// one") and works out the frames itself, on every size and rotation. Each rule
// is an NSLayoutConstraint, made from a view's anchors. SwiftUI's stacks and
// frames do the same job with less ceremony.
//
// Run: ./run 133

import UIKit

public final class Lesson: UIViewController {
    private var headerHeight: NSLayoutConstraint!

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        let header = makeBox(.systemBlue, "header: pinned to the safe area")
        let left = makeBox(.systemGreen, "half width")
        let right = makeBox(.systemOrange, "the rest")
        let badge = makeBox(.systemPink, "centered")

        // Turn off the old "autoresizing mask" so it doesn't add constraints
        // of its own that fight with ours. Forgetting this is the most common
        // Auto Layout mistake: the view ends up at (0, 0) or the log fills
        // with "Unable to simultaneously satisfy constraints".
        for box in [header, left, right, badge] {
            box.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(box) // add views first: constraints need a shared parent
        }

        let safe = view.safeAreaLayoutGuide     // stays clear of the notch and home bar
        let margins = view.layoutMarginsGuide   // the standard side margins

        // Keep a constraint to change it later.
        headerHeight = header.heightAnchor.constraint(equalToConstant: 100)

        // activate turns on many constraints at once.
        NSLayoutConstraint.activate([
            header.topAnchor.constraint(equalTo: safe.topAnchor, constant: 20),
            header.leadingAnchor.constraint(equalTo: margins.leadingAnchor),
            header.trailingAnchor.constraint(equalTo: margins.trailingAnchor),
            headerHeight,

            // Side by side, 12 points apart, under the header.
            left.topAnchor.constraint(equalTo: header.bottomAnchor, constant: 12),
            left.leadingAnchor.constraint(equalTo: header.leadingAnchor),
            left.widthAnchor.constraint(equalTo: header.widthAnchor, multiplier: 0.5),
            left.heightAnchor.constraint(equalToConstant: 140),
            right.topAnchor.constraint(equalTo: left.topAnchor),
            right.leadingAnchor.constraint(equalTo: left.trailingAnchor, constant: 12),
            right.trailingAnchor.constraint(equalTo: header.trailingAnchor),
            right.bottomAnchor.constraint(equalTo: left.bottomAnchor),

            // Centered below, with a fixed size.
            badge.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            badge.topAnchor.constraint(equalTo: left.bottomAnchor, constant: 40),
            badge.widthAnchor.constraint(equalToConstant: 160),
            badge.heightAnchor.constraint(equalTo: badge.widthAnchor), // square
        ])

        // Anchors are typed: a horizontal anchor can't be tied to a vertical
        // one, so this mistake is caught when you build, not when you run.
        // header.leadingAnchor.constraint(equalTo: safe.topAnchor) // ERROR: cannot convert value of type 'NSLayoutAnchor<NSLayoutYAxisAnchor>' to expected argument type 'NSLayoutAnchor<NSLayoutXAxisAnchor>'

        // A constraint can change later: set its constant, then lay out. The
        // button that does it is explained in lesson 135.
        let grow = UIButton(configuration: .filled(), primaryAction: UIAction(title: "Grow the header") { [weak self] _ in
            guard let self else { return }
            headerHeight.constant = headerHeight.constant == 100 ? 160 : 100
            view.layoutIfNeeded() // apply it now (lesson 141 animates this)
        })
        grow.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(grow)
        NSLayoutConstraint.activate([
            grow.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            grow.bottomAnchor.constraint(equalTo: safe.bottomAnchor, constant: -20),
        ])
    }

    // Auto Layout fills in the frames during the layout pass.
    public override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        let frames = view.subviews.map { "\(Int($0.frame.width))×\(Int($0.frame.height))" }
        print("sizes after layout: \(frames.joined(separator: ", "))")
    }

    // A colored box with a caption, centered by constraints of its own.
    private func makeBox(_ color: UIColor, _ caption: String) -> UIView {
        let box = UIView()
        box.backgroundColor = color
        box.layer.cornerRadius = 12
        let label = UILabel()
        label.text = caption
        label.textColor = .white
        label.font = .preferredFont(forTextStyle: .headline)
        label.numberOfLines = 0
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        box.addSubview(label)
        NSLayoutConstraint.activate([
            label.centerYAnchor.constraint(equalTo: box.centerYAnchor),
            label.leadingAnchor.constraint(equalTo: box.leadingAnchor, constant: 8),
            label.trailingAnchor.constraint(equalTo: box.trailingAnchor, constant: -8),
        ])
        return box
    }
}

// TRY IT: rotate the Simulator. Then change the left box's multiplier to 0.3.
// Nothing else needs to change.
