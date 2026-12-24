// 145: UITableView
//
// A UITableView shows a scrolling column of rows, split into sections. It
// doesn't hold your data. Instead it asks a data source: how many sections,
// how many rows in each, and what cell to show for a row. A delegate hears
// about taps. SwiftUI's List does the same job from a collection you pass it.
//
// Run: ./run 145

import UIKit

public final class Lesson: UIViewController, UITableViewDataSource, UITableViewDelegate {
    // The data lives in the controller, not in the table.
    private let sections: [(title: String, fruits: [String])] = [
        ("Berries", ["Strawberry", "Blueberry", "Raspberry", "Blackberry"]),
        ("Citrus", ["Orange", "Lemon", "Lime", "Grapefruit", "Mandarin"]),
        ("Stone fruit", ["Peach", "Plum", "Cherry", "Apricot", "Mango"]),
    ]
    private let tableView = UITableView(frame: .zero, style: .insetGrouped)

    public override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self // the table asks us for its content
        tableView.delegate = self   // and tells us about taps
        tableView.frame = view.bounds
        tableView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(tableView)
    }

    // MARK: UITableViewDataSource: the table asks, we answer.

    public func numberOfSections(in tableView: UITableView) -> Int {
        sections.count
    }

    public func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        sections[section].fruits.count
    }

    public func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        sections[section].title
    }

    // An IndexPath names a row: its section and its row within the section.
    // The table asks only for rows about to come on screen.
    public func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        print("cell for section \(indexPath.section), row \(indexPath.row)")
        // A new cell every time is wasteful: lesson 146 reuses them.
        let cell = UITableViewCell(style: .default, reuseIdentifier: nil)
        // The standard way to fill a cell's text, explained in lesson 147.
        var content = cell.defaultContentConfiguration()
        content.text = sections[indexPath.section].fruits[indexPath.row]
        cell.contentConfiguration = content
        return cell
    }

    // MARK: UITableViewDelegate

    public func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print("tapped \(sections[indexPath.section].fruits[indexPath.row])")
        tableView.deselectRow(at: indexPath, animated: true) // don't leave it grey
    }
}

// TRY IT: add a "Melons" section. Only the data changes; then call
// tableView.reloadData() if you change the data after the table is shown.
