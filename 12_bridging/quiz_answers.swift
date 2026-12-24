// Worked answers for quiz 12: Bridging
//
// There is often more than one good answer. If the checks pass, yours is fine.

import MapKit
import Observation
import SwiftUI
import UIKit

// 1. Return a map region centred on the coordinate, `meters` across in
// both directions, as lesson 157's updateUIView does. (Lesson 157)
func region(latitude: Double, longitude: Double, meters: Double) -> MKCoordinateRegion {
    let center = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    return MKCoordinateRegion(center: center, latitudinalMeters: meters, longitudinalMeters: meters)
}

// 2. The UITextField delegate in lesson 158 refuses an edit that would make
// the text longer than the limit. Given the current text, the range being
// replaced (an NSRange) and the replacement, should the edit be allowed?
// (Lesson 158)
func allowsEdit(current: String, range: NSRange, replacement: String, limit: Int) -> Bool {
    guard let range = Range(range, in: current) else { return false }
    return current.replacingCharacters(in: range, with: replacement).count <= limit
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
        let newText = textField.text ?? ""
        if text.wrappedValue != newText {
            text.wrappedValue = newText
        }
    }
}

// 4. Make a Binding that shows its value in capitals and stores whatever
// is set in capitals too. (Lesson 158)
func capitals(_ binding: Binding<String>) -> Binding<String> {
    Binding(
        get: { binding.wrappedValue.uppercased() },
        set: { binding.wrappedValue = $0.uppercased() }
    )
}

// 5. Return the PostScript name of the font a font picker's descriptor
// describes, as lesson 159's coordinator does. (Lesson 159)
func fontName(for descriptor: UIFontDescriptor) -> String {
    UIFont(descriptor: descriptor, size: descriptor.pointSize).fontName
}

// 6. Make a font picker that shows families only, not every face, with the
// coordinator as its delegate. (Lesson 159)
@MainActor
func makeFontPicker(delegate: any UIFontPickerViewControllerDelegate) -> UIFontPickerViewController {
    let configuration = UIFontPickerViewController.Configuration()
    configuration.includeFaces = false
    let picker = UIFontPickerViewController(configuration: configuration)
    picker.delegate = delegate
    return picker
}

// 7. Embed the child view controller in the parent, filling the parent's
// view: the three containment steps, and the child's view pinned to all four
// edges with Auto Layout. (Lesson 160)
@MainActor
func embed(_ child: UIViewController, in parent: UIViewController) {
    parent.addChild(child)
    child.view.translatesAutoresizingMaskIntoConstraints = false
    parent.view.addSubview(child.view)
    NSLayoutConstraint.activate([
        child.view.topAnchor.constraint(equalTo: parent.view.topAnchor),
        child.view.bottomAnchor.constraint(equalTo: parent.view.bottomAnchor),
        child.view.leadingAnchor.constraint(equalTo: parent.view.leadingAnchor),
        child.view.trailingAnchor.constraint(equalTo: parent.view.trailingAnchor),
    ])
    child.didMove(toParent: parent)
}

// 8. Make a hosting controller for the SwiftUI text that tells Auto Layout
// its size, and has a clear background. (Lesson 160)
@MainActor
func makeHost(_ text: String) -> UIHostingController<Text> {
    let host = UIHostingController(rootView: Text(text))
    host.sizingOptions = .intrinsicContentSize
    host.view.backgroundColor = .clear
    return host
}

// 9. Ask the hosting controller how big its SwiftUI view wants to be within
// the given width (any height). (Lesson 160)
@MainActor
func preferredHeight(of host: UIHostingController<Text>, width: CGFloat) -> CGFloat {
    host.sizeThatFits(in: CGSize(width: width, height: .greatestFiniteMagnitude)).height
}

// 10. The list layout configuration for lesson 161: inset grouped, with no
// separators. (Lesson 161)
@MainActor
func planetListConfiguration() -> UICollectionLayoutListConfiguration {
    var configuration = UICollectionLayoutListConfiguration(appearance: .insetGrouped)
    configuration.showsSeparators = false
    return configuration
}

// 11. A snapshot with one section per first letter (sections sorted), and
// in each section its planets in the order given. (Lesson 161)
@MainActor
func snapshot(of planets: [String]) -> NSDiffableDataSourceSnapshot<String, String> {
    var snapshot = NSDiffableDataSourceSnapshot<String, String>()
    let groups = Dictionary(grouping: planets) { String($0.prefix(1)) }
    for letter in groups.keys.sorted() {
        snapshot.appendSections([letter])
        snapshot.appendItems(groups[letter]!, toSection: letter)
    }
    return snapshot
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
    withObservationTracking {
        _ = model.tenths // only what is read here is tracked
    } onChange: {
        changed() // called once, on the first change after tracking
    }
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
        fill.frame = CGRect(x: 0, y: 0, width: bounds.width * model.progress, height: bounds.height)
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
        label.text = "\(model.tenths / 10).\(model.tenths % 10) s"
        button.configuration?.title = model.isRunning ? "Pause" : "Start"
    }
}

