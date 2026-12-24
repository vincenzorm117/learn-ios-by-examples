// 141: UIKit animations
//
// To animate in UIKit, change view properties (alpha, center, transform,
// backgroundColor) inside a UIView.animate block. The properties take their
// new values at once, and UIKit animates the drawing from old to new. Springs
// feel more natural than fixed curves. A UIViewPropertyAnimator is an
// animation you hold onto: you can pause it, scrub it or reverse it.
//
// Run: ./run 141

import UIKit

public final class Lesson: UIViewController {
    private let ball = UIView()
    private var ballLeading: NSLayoutConstraint!
    private var scrubber: UIViewPropertyAnimator?
    private let scrubbed = UIView()

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        ball.backgroundColor = .systemOrange
        ball.layer.cornerRadius = 30
        scrubbed.backgroundColor = .systemTeal
        scrubbed.layer.cornerRadius = 12

        // 1. A plain animation: fade and turn.
        let fade = UIButton(configuration: .tinted(), primaryAction: UIAction(title: "Fade and turn") { [weak self] _ in
            guard let ball = self?.ball else { return }
            UIView.animate(withDuration: 0.4, delay: 0, options: [.curveEaseInOut]) {
                ball.alpha = ball.alpha == 1 ? 0.3 : 1
                ball.transform = ball.transform.rotated(by: .pi / 2)
            } completion: { finished in
                print("fade finished: \(finished)")
            }
            // The model value is already the new one, while the drawing moves.
            print("alpha right after animate: \(ball.alpha)")
        })

        // 2. A spring, moving the ball by changing a constraint. Change the
        // constant first, then animate layoutIfNeeded so the new frame is
        // worked out inside the animation.
        let spring = UIButton(configuration: .filled(), primaryAction: UIAction(title: "Spring across") { [weak self] _ in
            guard let self else { return }
            let far = view.layoutMarginsGuide.layoutFrame.width - 60
            ballLeading.constant = ballLeading.constant == 0 ? far : 0
            UIView.animate(springDuration: 0.6, bounce: 0.4) {
                self.view.layoutIfNeeded()
            }
        })

        // 3. A property animator, scrubbed by a slider. It is made paused,
        // and fractionComplete picks the frame to show.
        let slider = UISlider()
        slider.addAction(UIAction { [weak self] action in
            guard let slider = action.sender as? UISlider else { return }
            self?.scrubber?.fractionComplete = CGFloat(slider.value)
        }, for: .valueChanged)

        let caption = UILabel()
        caption.text = "Drag the slider to scrub a UIViewPropertyAnimator"
        caption.font = .preferredFont(forTextStyle: .footnote)
        caption.textColor = .secondaryLabel
        caption.numberOfLines = 0

        let stack = UIStackView(arrangedSubviews: [fade, spring, caption, slider])
        stack.axis = .vertical
        stack.spacing = 16
        for subview in [ball, scrubbed, stack] {
            subview.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(subview)
        }
        let margins = view.layoutMarginsGuide
        ballLeading = ball.leadingAnchor.constraint(equalTo: margins.leadingAnchor)
        NSLayoutConstraint.activate([
            ball.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            ballLeading,
            ball.widthAnchor.constraint(equalToConstant: 60),
            ball.heightAnchor.constraint(equalToConstant: 60),
            scrubbed.topAnchor.constraint(equalTo: ball.bottomAnchor, constant: 60),
            scrubbed.leadingAnchor.constraint(equalTo: margins.leadingAnchor),
            scrubbed.widthAnchor.constraint(equalToConstant: 80),
            scrubbed.heightAnchor.constraint(equalToConstant: 80),
            stack.topAnchor.constraint(equalTo: scrubbed.bottomAnchor, constant: 120),
            stack.leadingAnchor.constraint(equalTo: margins.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: margins.trailingAnchor),
        ])
    }

    // Build the scrubbing animation once the views have their frames.
    public override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard scrubber == nil else { return }
        let distance = view.layoutMarginsGuide.layoutFrame.width - 80
        let animator = UIViewPropertyAnimator(duration: 1, curve: .easeInOut) { [scrubbed] in
            scrubbed.transform = CGAffineTransform(translationX: distance, y: 40).rotated(by: .pi)
            scrubbed.backgroundColor = .systemPurple
            scrubbed.layer.cornerRadius = 40
        }
        animator.pausesOnCompletion = true // keep it alive at the end, to scrub back
        animator.pauseAnimation()          // start it paused, at fraction 0
        scrubber = animator
        print("animator ready, state: \(animator.state == .active ? "active" : "inactive")")
    }
}

// TRY IT: add a button that calls scrubber?.startAnimation(), so the teal
// square finishes on its own from wherever the slider left it.
