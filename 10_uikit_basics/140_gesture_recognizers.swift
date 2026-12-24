// 140: Gesture recognizers
//
// Buttons handle their own touches. For any other view, attach a gesture
// recognizer: an object that watches the touches on a view and calls your
// method when it sees its gesture (a tap, a drag, a pinch). Continuous
// gestures such as a pan call you many times, with a `state` that goes from
// .began through .changed to .ended. They use target-action (lesson 136).
//
// Run: ./run 140

import UIKit

public final class Lesson: UIViewController {
    private let card = UILabel()
    private let hintLabel = UILabel()

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        card.text = "Drag me\nPinch me\nDouble-tap me\nHold me"
        card.numberOfLines = 0
        card.textAlignment = .center
        card.font = .preferredFont(forTextStyle: .title2)
        card.textColor = .white
        card.backgroundColor = .systemIndigo
        card.layer.cornerRadius = 24
        card.clipsToBounds = true
        card.frame = CGRect(x: 0, y: 0, width: 220, height: 220)
        // Labels and image views ignore touches until you turn this on.
        card.isUserInteractionEnabled = true
        view.addSubview(card)

        hintLabel.text = "In the Simulator, hold Option to pinch with two fingers."
        hintLabel.textColor = .secondaryLabel
        hintLabel.numberOfLines = 0
        hintLabel.textAlignment = .center
        hintLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(hintLabel)
        NSLayoutConstraint.activate([
            hintLabel.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            hintLabel.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            hintLabel.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])

        let pan = UIPanGestureRecognizer(target: self, action: #selector(panned(_:)))
        let pinch = UIPinchGestureRecognizer(target: self, action: #selector(pinched(_:)))
        let doubleTap = UITapGestureRecognizer(target: self, action: #selector(doubleTapped))
        doubleTap.numberOfTapsRequired = 2
        let hold = UILongPressGestureRecognizer(target: self, action: #selector(held(_:)))
        hold.minimumPressDuration = 0.5
        for recognizer in [pan, pinch, doubleTap, hold] {
            card.addGestureRecognizer(recognizer)
        }
        print("card has \(card.gestureRecognizers?.count ?? 0) gesture recognizers")
    }

    // Center the card once the view has its size, and only the first time.
    private var placed = false
    public override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if !placed {
            card.center = CGPoint(x: view.bounds.midX, y: view.bounds.midY)
            placed = true
        }
    }

    // A pan reports how far the finger has moved since it began. Adding that
    // to the center and then resetting it to zero moves the card by each
    // small step.
    @objc private func panned(_ pan: UIPanGestureRecognizer) {
        let move = pan.translation(in: view)
        card.center.x += move.x
        card.center.y += move.y
        pan.setTranslation(.zero, in: view)
        if pan.state == .ended {
            print("dropped at \(Int(card.center.x)), \(Int(card.center.y))")
        }
    }

    // A pinch reports a scale. Apply it to the transform, then reset it.
    @objc private func pinched(_ pinch: UIPinchGestureRecognizer) {
        card.transform = card.transform.scaledBy(x: pinch.scale, y: pinch.scale)
        pinch.scale = 1
    }

    @objc private func doubleTapped() {
        card.transform = .identity // back to normal size
        card.center = CGPoint(x: view.bounds.midX, y: view.bounds.midY)
        print("double tap: reset")
    }

    // A long press is continuous too: .began fires once the finger has been
    // held long enough.
    @objc private func held(_ hold: UILongPressGestureRecognizer) {
        switch hold.state {
        case .began:
            card.backgroundColor = .systemPink
            print("long press began")
        case .ended, .cancelled:
            card.backgroundColor = .systemIndigo
        default:
            break
        }
    }
}

// TRY IT: add a UIRotationGestureRecognizer that turns the card, with
// card.transform.rotated(by:). To pinch and rotate at once, look up
// gestureRecognizer(_:shouldRecognizeSimultaneouslyWith:) in the delegate.
