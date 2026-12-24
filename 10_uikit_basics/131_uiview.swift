// 131: UIView
//
// Everything on a UIKit screen is a UIView: a rectangle that draws itself and
// holds subviews. You make your own kinds by subclassing it. Each view is
// backed by a CALayer (from Core Animation), which does the actual drawing,
// and the layer has the extra looks: rounded corners, borders and shadows.
//
// Run: ./run 131

import UIKit

// A view subclass that sets up its own look. A SwiftUI view is a struct
// described again on each update; a UIView is an object you change in place.
final class BadgeView: UIView {
    // UIKit makes views in code with init(frame:).
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .systemIndigo
        layer.cornerRadius = 24
        layer.cornerCurve = .continuous // the smooth corners Apple's own UI uses
        // Shadows are drawn outside the view, so don't set clipsToBounds here.
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.3
        layer.shadowRadius = 12
        layer.shadowOffset = CGSize(width: 0, height: 6)
    }

    // Storyboards make views with init(coder:). A subclass that adds its own
    // init must provide this one too, even if it is never called.
    required init?(coder: NSCoder) {
        fatalError("not used")
    }
}

public final class Lesson: UIViewController {
    public override func viewDidLoad() {
        super.viewDidLoad()
        // System colors such as .systemBackground change for dark mode.
        view.backgroundColor = .systemGroupedBackground

        // A plain UIView with a color and a border.
        let plain = UIView(frame: CGRect(x: 40, y: 160, width: 140, height: 140))
        plain.backgroundColor = .systemTeal
        plain.layer.borderWidth = 4
        // Layers come from a lower-level framework, so they take a CGColor.
        plain.layer.borderColor = UIColor.systemBlue.cgColor
        // plain.layer.borderColor = UIColor.systemBlue // ERROR: cannot assign value of type 'UIColor' to type 'CGColor'
        view.addSubview(plain)

        // Our subclass. (Fixed frames for now: lesson 133 does better.)
        let badge = BadgeView(frame: CGRect(x: 210, y: 160, width: 140, height: 140))
        view.addSubview(badge)

        // Subviews sit inside their parent and move with it. clipsToBounds
        // cuts off anything that hangs over the parent's edges.
        let card = UIView(frame: CGRect(x: 40, y: 350, width: 310, height: 200))
        card.backgroundColor = .secondarySystemGroupedBackground
        card.layer.cornerRadius = 20
        card.clipsToBounds = true
        view.addSubview(card)

        let circle = UIView(frame: CGRect(x: 200, y: 90, width: 160, height: 160))
        circle.backgroundColor = .systemOrange
        circle.layer.cornerRadius = 80 // half the width makes a circle
        card.addSubview(circle) // its frame is in the card's coordinates

        // alpha fades a view and all of its subviews; isHidden removes it.
        let faded = UIView(frame: CGRect(x: 20, y: 20, width: 120, height: 60))
        faded.backgroundColor = .systemPink
        faded.alpha = 0.5
        card.addSubview(faded)

        print("view has \(view.subviews.count) subviews, card has \(card.subviews.count)")
        print("circle is in the card: \(circle.superview === card)")
    }
}

// TRY IT: set card.clipsToBounds to false and see where the circle goes. Then
// give the BadgeView a border as well.
