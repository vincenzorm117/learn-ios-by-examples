// Worked answers for quiz 10: UIKit basics
//
// There is often more than one good answer. If the checks pass, yours is fine.

import UIKit

// UIKit objects belong to the main actor, so these functions do too.

// 1. Make a square view at (0, 0) with the given side and background color.
// (Lesson 131)
@MainActor
func makeSquare(side: CGFloat, color: UIColor) -> UIView {
    let view = UIView(frame: CGRect(x: 0, y: 0, width: side, height: side))
    view.backgroundColor = color
    return view
}

// 2. Round the view's corners with the smooth (continuous) corner curve,
// and clip its subviews to them. (Lesson 131)
@MainActor
func roundCorners(_ view: UIView, radius: CGFloat) {
    view.layer.cornerRadius = radius
    view.layer.cornerCurve = .continuous
    view.clipsToBounds = true
}

// 3. Return the bounds of a view that has this frame. (Lesson 132)
@MainActor
func boundsOfView(withFrame frame: CGRect) -> CGRect {
    UIView(frame: frame).bounds
}

// 4. A child view with frame childFrame sits inside a parent. Turn a point
// in the child's coordinates into the parent's, with convert(_:to:).
// (Lesson 132)
@MainActor
func pointInParent(_ point: CGPoint, childFrame: CGRect) -> CGPoint {
    let parent = UIView(frame: CGRect(x: 0, y: 0, width: 500, height: 500))
    let child = UIView(frame: childFrame)
    parent.addSubview(child)
    return child.convert(point, to: parent)
}

// 5. Make a view of this size, turn it by `angle` radians with its
// transform, and return the size of its frame, rounded to whole points.
// (Lesson 132)
@MainActor
func turnedFrameSize(width: CGFloat, height: CGFloat, angle: CGFloat) -> CGSize {
    let view = UIView(frame: CGRect(x: 0, y: 0, width: width, height: height))
    view.transform = CGAffineTransform(rotationAngle: angle)
    // The frame is the smallest upright rectangle round the turned view.
    return CGSize(width: view.frame.width.rounded(), height: view.frame.height.rounded())
}

// 6. Make a container view at (0, 0), 300 by 200. Put a child in it, pinned
// to all four edges with this inset, using anchors. Lay out, then return the
// child's frame. (Lesson 133)
@MainActor
func pinnedFrame(inset: CGFloat) -> CGRect {
    let container = UIView(frame: CGRect(x: 0, y: 0, width: 300, height: 200))
    let child = UIView()
    child.translatesAutoresizingMaskIntoConstraints = false
    container.addSubview(child)
    NSLayoutConstraint.activate([
        child.topAnchor.constraint(equalTo: container.topAnchor, constant: inset),
        child.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -inset),
        child.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: inset),
        child.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -inset),
    ])
    container.layoutIfNeeded()
    return child.frame
}

// 7. In a container like the one in challenge 6, put a child of the given
// size in the middle, with anchors. Lay out, then return the child's frame.
// (Lesson 133)
@MainActor
func centeredFrame(size: CGSize) -> CGRect {
    let container = UIView(frame: CGRect(x: 0, y: 0, width: 300, height: 200))
    let child = UIView()
    child.translatesAutoresizingMaskIntoConstraints = false
    container.addSubview(child)
    NSLayoutConstraint.activate([
        child.centerXAnchor.constraint(equalTo: container.centerXAnchor),
        child.centerYAnchor.constraint(equalTo: container.centerYAnchor),
        child.widthAnchor.constraint(equalToConstant: size.width),
        child.heightAnchor.constraint(equalToConstant: size.height),
    ])
    container.layoutIfNeeded()
    return child.frame
}

// 8. In a container like the one in challenge 6, put a child in the top-left
// corner, half as wide as the container (use a multiplier) and 40 points
// tall. Return its frame after layout. (Lesson 133)
@MainActor
func halfWidthFrame() -> CGRect {
    let container = UIView(frame: CGRect(x: 0, y: 0, width: 300, height: 200))
    let child = UIView()
    child.translatesAutoresizingMaskIntoConstraints = false
    container.addSubview(child)
    NSLayoutConstraint.activate([
        child.topAnchor.constraint(equalTo: container.topAnchor),
        child.leadingAnchor.constraint(equalTo: container.leadingAnchor),
        child.widthAnchor.constraint(equalTo: container.widthAnchor, multiplier: 0.5),
        child.heightAnchor.constraint(equalToConstant: 40),
    ])
    container.layoutIfNeeded()
    return child.frame
}

// 9. Make a horizontal UIStackView, `totalWidth` wide and 50 tall, holding
// `count` plain views with equal widths and the given spacing. Lay it out
// and return the widths of its views. (Lesson 134)
@MainActor
func equalTileWidths(count: Int, spacing: CGFloat, totalWidth: CGFloat) -> [CGFloat] {
    let stack = UIStackView(arrangedSubviews: (0..<count).map { _ in UIView() })
    stack.frame = CGRect(x: 0, y: 0, width: totalWidth, height: 50)
    stack.axis = .horizontal
    stack.spacing = spacing
    stack.distribution = .fillEqually
    stack.layoutIfNeeded()
    return stack.arrangedSubviews.map(\.frame.width)
}

// 10. Make a vertical stack of three views, each 50 tall, 10 apart. Hide the
// middle one if asked. Return the height the stack needs:
// stack.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize).height.
// (Lesson 134)
@MainActor
func stackHeight(hidingMiddle: Bool) -> CGFloat {
    let views = (0..<3).map { _ in UIView() }
    for view in views {
        view.heightAnchor.constraint(equalToConstant: 50).isActive = true
    }
    views[1].isHidden = hidingMiddle // a hidden view takes no space, and no gap
    let stack = UIStackView(arrangedSubviews: views)
    stack.axis = .vertical
    stack.spacing = 10
    return stack.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize).height
}

// 11. Return a filled button configuration with the title "Download", the
// subtitle "12 MB", the symbol "arrow.down.circle" and capsule corners.
// (Lesson 135)
@MainActor
func downloadConfiguration() -> UIButton.Configuration {
    var config = UIButton.Configuration.filled()
    config.title = "Download"
    config.subtitle = "12 MB"
    config.image = UIImage(systemName: "arrow.down.circle")
    config.cornerStyle = .capsule
    return config
}

// 12. Make a label for the text that wraps onto as many lines as it needs,
// uses the body text style, and follows the user's text size setting.
// (Lesson 135)
@MainActor
func wrappingLabel(_ text: String) -> UILabel {
    let label = UILabel()
    label.text = text
    label.numberOfLines = 0
    label.font = .preferredFont(forTextStyle: .body)
    label.adjustsFontForContentSizeCategory = true
    return label
}

// A class for challenge 13 to change.
@MainActor
final class Counter {
    var count = 0
}

// 13. Make a button whose primary action, a UIAction, adds one to the
// counter. (Lesson 136)
@MainActor
func counterButton(for counter: Counter) -> UIButton {
    // The button keeps the closure; the closure keeps the counter alive.
    UIButton(primaryAction: UIAction(title: "Add one") { _ in
        counter.count += 1
    })
}

// 14. A delegate's textField(_:shouldChangeCharactersIn:replacementString:)
// gets the current text, the NSRange to replace and the new text. Return
// whether the result would be at most 4 characters, all digits. (Lesson 137)
func acceptsCode(current: String, range: NSRange, replacement: String) -> Bool {
    guard let swiftRange = Range(range, in: current) else { return false }
    let proposed = current.replacingCharacters(in: swiftRange, with: replacement)
    return proposed.count <= 4 && proposed.allSatisfy(\.isNumber)
}

// 15. Return a symbol configuration for 40-point bold symbols. (Lesson 138)
@MainActor
func boldSymbols() -> UIImage.SymbolConfiguration {
    UIImage.SymbolConfiguration(pointSize: 40, weight: .bold)
}

// 16. Make a scroll view 300 by 400. Fill it with a vertical stack of `rows`
// views, each `rowHeight` tall, with no spacing, pinned to the content
// layout guide and as wide as the frame layout guide. Lay out and return the
// scroll view's contentSize. (Lesson 139)
@MainActor
func scrollContentSize(rows: Int, rowHeight: CGFloat) -> CGSize {
    let scrollView = UIScrollView(frame: CGRect(x: 0, y: 0, width: 300, height: 400))
    let stack = UIStackView()
    stack.axis = .vertical
    for _ in 0..<rows {
        let row = UIView()
        row.heightAnchor.constraint(equalToConstant: rowHeight).isActive = true
        stack.addArrangedSubview(row)
    }
    stack.translatesAutoresizingMaskIntoConstraints = false
    scrollView.addSubview(stack)
    let content = scrollView.contentLayoutGuide
    NSLayoutConstraint.activate([
        stack.topAnchor.constraint(equalTo: content.topAnchor),
        stack.bottomAnchor.constraint(equalTo: content.bottomAnchor),
        stack.leadingAnchor.constraint(equalTo: content.leadingAnchor),
        stack.trailingAnchor.constraint(equalTo: content.trailingAnchor),
        stack.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),
    ])
    scrollView.layoutIfNeeded()
    return scrollView.contentSize
}

// 17. Let the label take a double tap: add a UITapGestureRecognizer that
// needs two taps (it can have no target), and turn on what labels need to
// receive touches. (Lesson 140)
@MainActor
func makeDoubleTappable(_ label: UILabel) {
    let doubleTap = UITapGestureRecognizer(target: nil, action: nil)
    doubleTap.numberOfTapsRequired = 2
    label.addGestureRecognizer(doubleTap)
    label.isUserInteractionEnabled = true // labels ignore touches by default
}

// 18. Fade the view out with UIView.animate over 0.3 seconds. Return its
// alpha straight after the call. (Lesson 141)
@MainActor
func fadeOut(_ view: UIView) -> CGFloat {
    UIView.animate(withDuration: 0.3) {
        view.alpha = 0
    }
    return view.alpha // already 0: only the drawing is animated
}

// 19. Make a navigation controller: a plain UIViewController for each title,
// the first as the root, the rest pushed on top without animation.
// (Lesson 142)
@MainActor
func navigationStack(titles: [String]) -> UINavigationController {
    let controllers = titles.map { title in
        let controller = UIViewController()
        controller.title = title
        return controller
    }
    let navigation = UINavigationController(rootViewController: controllers[0])
    for controller in controllers.dropFirst() {
        navigation.pushViewController(controller, animated: false)
    }
    return navigation
}

// 20. Make a plain view controller to present as a page sheet that rests at
// medium or large height and shows the grabber. (Lesson 143)
@MainActor
func halfSheet() -> UIViewController {
    let controller = UIViewController()
    controller.modalPresentationStyle = .pageSheet
    if let sheet = controller.sheetPresentationController {
        sheet.detents = [.medium(), .large()]
        sheet.prefersGrabberVisible = true
    }
    return controller
}

// 21. Make an alert titled "Delete NAME?" with the message "This can't be
// undone.", a "Cancel" button and a destructive "Delete" button, in that
// order. (Lesson 144)
@MainActor
func deleteAlert(name: String) -> UIAlertController {
    let alert = UIAlertController(title: "Delete \(name)?", message: "This can't be undone.", preferredStyle: .alert)
    alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
    alert.addAction(UIAlertAction(title: "Delete", style: .destructive))
    return alert
}

// 22. Make an action sheet with no title, one default action for each of the
// places, then "Cancel". (Lesson 144)
@MainActor
func shareSheet(places: [String]) -> UIAlertController {
    let sheet = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
    for place in places {
        sheet.addAction(UIAlertAction(title: place, style: .default))
    }
    sheet.addAction(UIAlertAction(title: "Cancel", style: .cancel))
    return sheet
}
