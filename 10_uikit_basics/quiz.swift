// Quiz 10: UIKit basics (lessons 129-144)
//
// Replace each todo() with your own code, then run: ./quiz 10
// Check just one challenge, such as number 3: ./quiz 10 3
// Worked answers: quiz_answers.swift, next to this file

import QuizSupport // todo(), check() and expect()
import UIKit

// UIKit objects belong to the main actor, so these functions do too.

// 1. Make a square view at (0, 0) with the given side and background color.
// (Lesson 131)
@MainActor
func makeSquare(side: CGFloat, color: UIColor) -> UIView {
    todo()
}

// 2. Round the view's corners with the smooth (continuous) corner curve,
// and clip its subviews to them. (Lesson 131)
@MainActor
func roundCorners(_ view: UIView, radius: CGFloat) {
    todo()
}

// 3. Return the bounds of a view that has this frame. (Lesson 132)
@MainActor
func boundsOfView(withFrame frame: CGRect) -> CGRect {
    todo()
}

// 4. A child view with frame childFrame sits inside a parent. Turn a point
// in the child's coordinates into the parent's, with convert(_:to:).
// (Lesson 132)
@MainActor
func pointInParent(_ point: CGPoint, childFrame: CGRect) -> CGPoint {
    todo()
}

// 5. Make a view of this size, turn it by `angle` radians with its
// transform, and return the size of its frame, rounded to whole points.
// (Lesson 132)
@MainActor
func turnedFrameSize(width: CGFloat, height: CGFloat, angle: CGFloat) -> CGSize {
    todo()
}

// 6. Make a container view at (0, 0), 300 by 200. Put a child in it, pinned
// to all four edges with this inset, using anchors. Lay out, then return the
// child's frame. (Lesson 133)
@MainActor
func pinnedFrame(inset: CGFloat) -> CGRect {
    todo()
}

// 7. In a container like the one in challenge 6, put a child of the given
// size in the middle, with anchors. Lay out, then return the child's frame.
// (Lesson 133)
@MainActor
func centeredFrame(size: CGSize) -> CGRect {
    todo()
}

// 8. In a container like the one in challenge 6, put a child in the top-left
// corner, half as wide as the container (use a multiplier) and 40 points
// tall. Return its frame after layout. (Lesson 133)
@MainActor
func halfWidthFrame() -> CGRect {
    todo()
}

// 9. Make a horizontal UIStackView, `totalWidth` wide and 50 tall, holding
// `count` plain views with equal widths and the given spacing. Lay it out
// and return the widths of its views. (Lesson 134)
@MainActor
func equalTileWidths(count: Int, spacing: CGFloat, totalWidth: CGFloat) -> [CGFloat] {
    todo()
}

// 10. Make a vertical stack of three views, each 50 tall, 10 apart. Hide the
// middle one if asked. Return the height the stack needs:
// stack.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize).height.
// (Lesson 134)
@MainActor
func stackHeight(hidingMiddle: Bool) -> CGFloat {
    todo()
}

// 11. Return a filled button configuration with the title "Download", the
// subtitle "12 MB", the symbol "arrow.down.circle" and capsule corners.
// (Lesson 135)
@MainActor
func downloadConfiguration() -> UIButton.Configuration {
    todo()
}

// 12. Make a label for the text that wraps onto as many lines as it needs,
// uses the body text style, and follows the user's text size setting.
// (Lesson 135)
@MainActor
func wrappingLabel(_ text: String) -> UILabel {
    todo()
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
    todo()
}

// 14. A delegate's textField(_:shouldChangeCharactersIn:replacementString:)
// gets the current text, the NSRange to replace and the new text. Return
// whether the result would be at most 4 characters, all digits. (Lesson 137)
func acceptsCode(current: String, range: NSRange, replacement: String) -> Bool {
    todo()
}

// 15. Return a symbol configuration for 40-point bold symbols. (Lesson 138)
@MainActor
func boldSymbols() -> UIImage.SymbolConfiguration {
    todo()
}

// 16. Make a scroll view 300 by 400. Fill it with a vertical stack of `rows`
// views, each `rowHeight` tall, with no spacing, pinned to the content
// layout guide and as wide as the frame layout guide. Lay out and return the
// scroll view's contentSize. (Lesson 139)
@MainActor
func scrollContentSize(rows: Int, rowHeight: CGFloat) -> CGSize {
    todo()
}

// 17. Let the label take a double tap: add a UITapGestureRecognizer that
// needs two taps (it can have no target), and turn on what labels need to
// receive touches. (Lesson 140)
@MainActor
func makeDoubleTappable(_ label: UILabel) {
    todo()
}

// 18. Fade the view out with UIView.animate over 0.3 seconds. Return its
// alpha straight after the call. (Lesson 141)
@MainActor
func fadeOut(_ view: UIView) -> CGFloat {
    todo()
}

// 19. Make a navigation controller: a plain UIViewController for each title,
// the first as the root, the rest pushed on top without animation.
// (Lesson 142)
@MainActor
func navigationStack(titles: [String]) -> UINavigationController {
    todo()
}

// 20. Make a plain view controller to present as a page sheet that rests at
// medium or large height and shows the grabber. (Lesson 143)
@MainActor
func halfSheet() -> UIViewController {
    todo()
}

// 21. Make an alert titled "Delete NAME?" with the message "This can't be
// undone.", a "Cancel" button and a destructive "Delete" button, in that
// order. (Lesson 144)
@MainActor
func deleteAlert(name: String) -> UIAlertController {
    todo()
}

// 22. Make an action sheet with no title, one default action for each of the
// places, then "Cancel". (Lesson 144)
@MainActor
func shareSheet(places: [String]) -> UIAlertController {
    todo()
}

// ---------------------------------------------------------------------------
// The checks for your answers. There is nothing to change below.
// ---------------------------------------------------------------------------

check(1, "makeSquare") {
    let square = makeSquare(side: 80, color: .systemRed)
    expect(square.frame, CGRect(x: 0, y: 0, width: 80, height: 80))
    expect(square.backgroundColor, .systemRed)
}

check(2, "roundCorners") {
    let view = UIView()
    roundCorners(view, radius: 12)
    expect(view.layer.cornerRadius, 12)
    expect(view.layer.cornerCurve, .continuous)
    expect(view.clipsToBounds, true)
}

check(3, "boundsOfView") {
    expect(boundsOfView(withFrame: CGRect(x: 10, y: 20, width: 100, height: 50)),
           CGRect(x: 0, y: 0, width: 100, height: 50))
}

check(4, "pointInParent") {
    expect(pointInParent(CGPoint(x: 10, y: 10), childFrame: CGRect(x: 20, y: 30, width: 100, height: 100)),
           CGPoint(x: 30, y: 40))
}

check(5, "turnedFrameSize") {
    expect(turnedFrameSize(width: 100, height: 50, angle: .pi / 2), CGSize(width: 50, height: 100))
    expect(turnedFrameSize(width: 100, height: 100, angle: .pi / 4), CGSize(width: 141, height: 141))
    expect(turnedFrameSize(width: 100, height: 50, angle: 0), CGSize(width: 100, height: 50))
}

check(6, "pinnedFrame") {
    expect(pinnedFrame(inset: 16), CGRect(x: 16, y: 16, width: 268, height: 168))
    expect(pinnedFrame(inset: 0), CGRect(x: 0, y: 0, width: 300, height: 200))
}

check(7, "centeredFrame") {
    expect(centeredFrame(size: CGSize(width: 100, height: 60)), CGRect(x: 100, y: 70, width: 100, height: 60))
}

check(8, "halfWidthFrame") {
    expect(halfWidthFrame(), CGRect(x: 0, y: 0, width: 150, height: 40))
}

check(9, "equalTileWidths") {
    expect(equalTileWidths(count: 3, spacing: 10, totalWidth: 320), [100, 100, 100])
    expect(equalTileWidths(count: 2, spacing: 0, totalWidth: 300), [150, 150])
}

check(10, "stackHeight") {
    expect(stackHeight(hidingMiddle: false), 170)
    expect(stackHeight(hidingMiddle: true), 110)
}

check(11, "downloadConfiguration") {
    let config = downloadConfiguration()
    expect(config.title, "Download")
    expect(config.subtitle, "12 MB")
    expect(config.image != nil, "expected an image")
    expect(config.cornerStyle, .capsule)
}

check(12, "wrappingLabel") {
    let label = wrappingLabel("Hello")
    expect(label.text, "Hello")
    expect(label.numberOfLines, 0)
    expect(label.font, UIFont.preferredFont(forTextStyle: .body))
    expect(label.adjustsFontForContentSizeCategory, true)
}

check(13, "counterButton") {
    let counter = Counter()
    let button = counterButton(for: counter)
    button.sendActions(for: .touchUpInside)
    button.sendActions(for: .touchUpInside)
    expect(counter.count, 2)
}

check(14, "acceptsCode") {
    expect(acceptsCode(current: "12", range: NSRange(location: 2, length: 0), replacement: "3"), true)
    expect(acceptsCode(current: "12", range: NSRange(location: 2, length: 0), replacement: "a"), false)
    expect(acceptsCode(current: "1234", range: NSRange(location: 4, length: 0), replacement: "5"), false)
    expect(acceptsCode(current: "1234", range: NSRange(location: 0, length: 4), replacement: "99"), true)
    expect(acceptsCode(current: "123", range: NSRange(location: 2, length: 1), replacement: ""), true)
}

check(15, "boldSymbols") {
    expect(boldSymbols(), UIImage.SymbolConfiguration(pointSize: 40, weight: .bold))
}

check(16, "scrollContentSize") {
    expect(scrollContentSize(rows: 10, rowHeight: 50), CGSize(width: 300, height: 500))
    expect(scrollContentSize(rows: 3, rowHeight: 20), CGSize(width: 300, height: 60))
}

check(17, "makeDoubleTappable") {
    let label = UILabel()
    makeDoubleTappable(label)
    expect(label.isUserInteractionEnabled, true)
    let taps = label.gestureRecognizers?.compactMap { $0 as? UITapGestureRecognizer } ?? []
    expect(taps.count, 1)
    expect(taps.first?.numberOfTapsRequired, 2)
}

check(18, "fadeOut") {
    expect(fadeOut(UIView()), 0)
}

check(19, "navigationStack") {
    let navigation = navigationStack(titles: ["Root", "A", "B"])
    expect(navigation.viewControllers.map { $0.title ?? "" }, ["Root", "A", "B"])
    expect(navigation.topViewController?.title, "B")
    navigation.popViewController(animated: false)
    expect(navigation.topViewController?.title, "A")
}

check(20, "halfSheet") {
    let controller = halfSheet()
    expect(controller.modalPresentationStyle, .pageSheet)
    let sheet = controller.sheetPresentationController
    expect(sheet?.detents.map(\.identifier), [.medium, .large])
    expect(sheet?.prefersGrabberVisible, true)
}

check(21, "deleteAlert") {
    let alert = deleteAlert(name: "photo")
    expect(alert.title, "Delete photo?")
    expect(alert.message, "This can't be undone.")
    expect(alert.preferredStyle, .alert)
    expect(alert.actions.map { $0.title ?? "" }, ["Cancel", "Delete"])
    expect(alert.actions.map(\.style), [.cancel, .destructive])
}

check(22, "shareSheet") {
    let sheet = shareSheet(places: ["Mail", "Notes"])
    expect(sheet.title, nil)
    expect(sheet.preferredStyle, .actionSheet)
    expect(sheet.actions.map { $0.title ?? "" }, ["Mail", "Notes", "Cancel"])
    expect(sheet.actions.map(\.style), [.default, .default, .cancel])
}

finish()
