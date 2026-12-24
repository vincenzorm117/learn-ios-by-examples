// 132: Frames and bounds
//
// A view's `frame` is its rectangle in its parent's coordinates: where it
// sits. Its `bounds` is the same rectangle in its own coordinates: usually at
// (0, 0), with the same size. They differ once a view is turned or scaled,
// because the frame then has to cover the turned shape. Points are not pixels:
// this iPhone has 3 pixels per point.
//
// Run: ./run 132

import UIKit

public final class Lesson: UIViewController {
    private let box = UIView()
    private let turned = UIView()
    private let dot = UIView()
    private let infoLabel = UILabel()

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        box.backgroundColor = .systemBlue
        turned.backgroundColor = .systemGreen
        dot.backgroundColor = .systemRed
        dot.layer.cornerRadius = 10
        box.addSubview(dot) // the dot lives in the box's coordinates
        infoLabel.numberOfLines = 0
        infoLabel.font = .monospacedSystemFont(ofSize: 15, weight: .regular)
        for subview in [box, turned, infoLabel] {
            view.addSubview(subview)
        }
    }

    // Without Auto Layout you set frames yourself, and the right place to do
    // it is here: this runs whenever the view's size changes, such as on
    // rotation, so the frames always fit the current size.
    public override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        let area = view.safeAreaLayoutGuide.layoutFrame // the safe part, in view's coordinates
        let width = area.width - 40

        box.frame = CGRect(x: area.minX + 20, y: area.minY + 20, width: width, height: 120)
        // bounds starts at (0, 0), so this puts the dot in the box's corner
        // wherever the box is.
        dot.frame = CGRect(x: box.bounds.maxX - 30, y: 10, width: 20, height: 20)

        // Set the frame first, then the transform. While a view is
        // transformed, don't set its frame: change bounds and center instead.
        turned.transform = .identity
        turned.frame = CGRect(x: area.midX - 60, y: box.frame.maxY + 50, width: 120, height: 120)
        turned.transform = CGAffineTransform(rotationAngle: .pi / 4) // 45 degrees

        infoLabel.frame = CGRect(x: area.minX + 20, y: turned.frame.maxY + 30, width: width, height: 170)

        // convert(_:to:) moves a point or rectangle between coordinate spaces.
        let dotInView = box.convert(dot.frame, to: view)
        infoLabel.text = [
            row("box.frame", box.frame),
            row("box.bounds", box.bounds),
            row("dot.frame", dot.frame) + " (in box)",
            row("dot in view", dotInView),
            row("turned.frame", turned.frame),
            row("turned.bounds", turned.bounds),
            "scale: \(Int(view.traitCollection.displayScale)) pixels per point",
        ].joined(separator: "\n")
    }

    // One line of the table: a name, then the rectangle as "x,y w×h".
    private func row(_ name: String, _ rect: CGRect) -> String {
        name.padding(toLength: 14, withPad: " ", startingAt: 0)
            + "\(Int(rect.minX)),\(Int(rect.minY)) \(Int(rect.width))×\(Int(rect.height))"
    }

    public override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        print(infoLabel.text ?? "")
    }
}

// TRY IT: change the rotation to .pi / 2. Why are frame and bounds the same
// size again?
