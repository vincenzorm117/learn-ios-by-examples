// Quiz 12: Bridging (lessons 157-162)
//
// Replace each todo() with your own code, then run: ./quiz 12
// Check just one challenge, such as number 3: ./quiz 12 3
// Worked answers: quiz_answers.swift, next to this file

import QuizSupport // todo(), check() and expect()
import MapKit
import Observation
import SwiftUI
import UIKit

// 1. Return a map region centred on the coordinate, `meters` across in
// both directions, as lesson 157's updateUIView does. (Lesson 157)
func region(latitude: Double, longitude: Double, meters: Double) -> MKCoordinateRegion {
    todo()
}

// 2. The UITextField delegate in lesson 158 refuses an edit that would make
// the text longer than the limit. Given the current text, the range being
// replaced (an NSRange) and the replacement, should the edit be allowed?
// (Lesson 158)
func allowsEdit(current: String, range: NSRange, replacement: String, limit: Int) -> Bool {
    todo()
}

// 3. A coordinator that writes the field's text back through its binding
// whenever UIKit reports a change. Write textFieldDidChangeSelection.
// (Lesson 158)
final class TextCoordinator: NSObject, UITextFieldDelegate {
    var text: Binding<String>

    init(text: Binding<String>) {
        self.text = text
    }

    func textFieldDidChangeSelection(_ textField: UITextField) {
        todo()
    }
}

// 4. Make a Binding that shows its value in capitals and stores whatever
// is set in capitals too. (Lesson 158)
func capitals(_ binding: Binding<String>) -> Binding<String> {
    todo()
}

// 5. Return the PostScript name of the font a font picker's descriptor
// describes, as lesson 159's coordinator does. (Lesson 159)
func fontName(for descriptor: UIFontDescriptor) -> String {
    todo()
}

// 6. Make a font picker that shows families only, not every face, with the
// coordinator as its delegate. (Lesson 159)
@MainActor
func makeFontPicker(delegate: any UIFontPickerViewControllerDelegate) -> UIFontPickerViewController {
    todo()
}

// 7. Embed the child view controller in the parent, filling the parent's
// view: the three containment steps, and the child's view pinned to all four
// edges with Auto Layout. (Lesson 160)
@MainActor
func embed(_ child: UIViewController, in parent: UIViewController) {
    todo()
}

// 8. Make a hosting controller for the SwiftUI text that tells Auto Layout
// its size, and has a clear background. (Lesson 160)
@MainActor
func makeHost(_ text: String) -> UIHostingController<Text> {
    todo()
}

// 9. Ask the hosting controller how big its SwiftUI view wants to be within
// the given width (any height). (Lesson 160)
@MainActor
func preferredHeight(of host: UIHostingController<Text>, width: CGFloat) -> CGFloat {
    todo()
}

// 10. The list layout configuration for lesson 161: inset grouped, with no
// separators. (Lesson 161)
@MainActor
func planetListConfiguration() -> UICollectionLayoutListConfiguration {
    todo()
}

// 11. A snapshot with one section per first letter (sections sorted), and
// in each section its planets in the order given. (Lesson 161)
@MainActor
func snapshot(of planets: [String]) -> NSDiffableDataSourceSnapshot<String, String> {
    todo()
}

// The model for challenges 12 to 14.
@MainActor
@Observable
final class Stopwatch {
    var tenths = 0
    var isRunning = false
    var progress: Double { min(1, Double(tenths) / 100) }
}

// 12. UIKit tracks what updateProperties() reads, with the same machinery
// SwiftUI uses: withObservationTracking. Read only model.tenths inside it,
// and call changed() when that changes. (Lesson 162)
@MainActor
func watchTenths(_ model: Stopwatch, changed: @escaping @Sendable () -> Void) {
    todo()
}

// 13. Write layoutSubviews for the bar: the fill is as tall as the bar and
// as wide as the bar times model.progress. (Lesson 162)
final class ProgressBar: UIView {
    let model: Stopwatch
    let fill = UIView()

    init(model: Stopwatch) {
        self.model = model
        super.init(frame: .zero)
        addSubview(fill)
    }

    required init?(coder: NSCoder) { fatalError("not used") }

    override func layoutSubviews() {
        super.layoutSubviews()
        todo()
    }
}

// 14. Write updateProperties for the view controller: the label shows the
// time as "4.2 s", and the button's title is "Pause" while running and
// "Start" otherwise. (Lesson 162)
final class StopwatchController: UIViewController {
    let model = Stopwatch()
    let label = UILabel()
    let button = UIButton(configuration: .filled())

    override func updateProperties() {
        super.updateProperties()
        todo()
    }
}

// ---------------------------------------------------------------------------
// The checks for your answers. There is nothing to change below.
// ---------------------------------------------------------------------------

check(1, "region") {
    let r = region(latitude: 51.5, longitude: -0.12, meters: 20_000)
    expect(r.center.latitude, 51.5, within: 0.0001)
    expect(r.center.longitude, -0.12, within: 0.0001)
    expect(r.span.latitudeDelta, 0.18, within: 0.01) // about 111 km per degree
}

check(2, "allowsEdit") {
    expect(allowsEdit(current: "Swift", range: NSRange(location: 5, length: 0), replacement: "UI", limit: 7), true)
    expect(allowsEdit(current: "Swift", range: NSRange(location: 5, length: 0), replacement: "UIKit", limit: 7), false)
    expect(allowsEdit(current: "Swift", range: NSRange(location: 0, length: 5), replacement: "Objective", limit: 9), true)
    expect(allowsEdit(current: "Swift", range: NSRange(location: 4, length: 1), replacement: "", limit: 3), false)
}

check(3, "TextCoordinator") {
    final class Box { var value = "" }
    let box = Box()
    let coordinator = TextCoordinator(text: Binding(get: { box.value }, set: { box.value = $0 }))
    let field = UITextField()
    field.text = "typed"
    coordinator.textFieldDidChangeSelection(field)
    expect(box.value, "typed")
}

check(4, "capitals") {
    final class Box { var value = "swift" }
    let box = Box()
    let binding = capitals(Binding(get: { box.value }, set: { box.value = $0 }))
    expect(binding.wrappedValue, "SWIFT")
    binding.wrappedValue = "uikit"
    expect(box.value, "UIKIT")
}

check(5, "fontName") {
    expect(fontName(for: UIFontDescriptor(name: "Georgia", size: 12)), "Georgia")
    expect(fontName(for: UIFontDescriptor(name: "Georgia-Bold", size: 30)), "Georgia-Bold")
}

check(6, "makeFontPicker") {
    final class Delegate: NSObject, UIFontPickerViewControllerDelegate {}
    let delegate = Delegate()
    let picker = makeFontPicker(delegate: delegate)
    expect(picker.configuration.includeFaces, false)
    expect(picker.delegate === delegate, true)
}

check(7, "embed") {
    let parent = UIViewController()
    parent.view.frame = CGRect(x: 0, y: 0, width: 300, height: 500)
    let child = UIViewController()
    embed(child, in: parent)
    parent.view.layoutIfNeeded()
    expect(parent.children.first === child, true)
    expect(child.parent === parent, true)
    expect(child.view.superview === parent.view, true)
    expect(child.view.frame, CGRect(x: 0, y: 0, width: 300, height: 500))
}

check(8, "makeHost") {
    let host = makeHost("Hello")
    expect(host.sizingOptions, .intrinsicContentSize)
    expect(host.view.backgroundColor, .clear)
}

check(9, "preferredHeight") {
    let host = UIHostingController(rootView: Text("One line"))
    let wide = preferredHeight(of: host, width: 400)
    let long = UIHostingController(rootView: Text(String(repeating: "Many words here. ", count: 20)))
    expect(wide > 10 && wide < 40, "one line of text should be about 20 points tall, not \(wide)")
    expect(preferredHeight(of: long, width: 200) > wide * 5, "long text in a narrow width should be much taller")
}

check(10, "planetListConfiguration") {
    let configuration = planetListConfiguration()
    expect(configuration.appearance, .insetGrouped)
    expect(configuration.showsSeparators, false)
}

check(11, "snapshot") {
    let s = snapshot(of: ["Mars", "Earth", "Mercury", "Jupiter", "Venus"])
    expect(s.sectionIdentifiers, ["E", "J", "M", "V"])
    expect(s.itemIdentifiers(inSection: "M"), ["Mars", "Mercury"])
    expect(s.numberOfItems, 5)
}

check(12, "watchTenths") {
    final class Counter: @unchecked Sendable { var calls = 0 }
    let counter = Counter()
    let model = Stopwatch()
    watchTenths(model) { counter.calls += 1 }
    model.isRunning = true // not read, so not tracked
    expect(counter.calls, 0)
    model.tenths = 5
    expect(counter.calls, 1)
}

check(13, "ProgressBar") {
    let model = Stopwatch()
    let bar = ProgressBar(model: model)
    bar.frame = CGRect(x: 0, y: 0, width: 200, height: 10)
    model.tenths = 25
    bar.setNeedsLayout()
    bar.layoutIfNeeded()
    expect(bar.fill.frame, CGRect(x: 0, y: 0, width: 50, height: 10))
    model.tenths = 400 // progress stops at 1
    bar.setNeedsLayout()
    bar.layoutIfNeeded()
    expect(bar.fill.frame.width, 200)
}

check(14, "StopwatchController") {
    let controller = StopwatchController()
    controller.model.tenths = 42
    controller.model.isRunning = true
    controller.loadViewIfNeeded()
    controller.updatePropertiesIfNeeded()
    expect(controller.label.text, "4.2 s")
    expect(controller.button.configuration?.title, "Pause")
}

finish()
