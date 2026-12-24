// 147: Cell content configurations
//
// Rather than reaching into a cell's own labels, you describe what it should
// show with a UIListContentConfiguration: a value holding text, secondary
// text, an image and how each looks. Set it as the cell's
// contentConfiguration and the cell builds the views. Standard styles match
// the system apps: plain, subtitle, value. A UIBackgroundConfiguration does
// the same for the background.
//
// Run: ./run 147

import UIKit

public final class Lesson: UIViewController, UITableViewDataSource {
    private let tableView = UITableView(frame: .zero, style: .insetGrouped)
    private let titles = ["Cell styles", "Images and text", "Accessories and backgrounds"]

    public override func viewDidLoad() {
        super.viewDidLoad()
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        tableView.dataSource = self
        tableView.frame = view.bounds
        tableView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(tableView)
    }

    public func numberOfSections(in tableView: UITableView) -> Int { titles.count }
    public func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? { titles[section] }
    public func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 3 }

    public func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        // Reset what earlier rows may have set (lesson 146).
        cell.accessoryType = .none
        cell.backgroundConfiguration = nil

        switch (indexPath.section, indexPath.row) {
        // The three standard styles.
        case (0, 0):
            var content = UIListContentConfiguration.cell()
            content.text = "Plain cell"
            cell.contentConfiguration = content
        case (0, 1):
            var content = UIListContentConfiguration.subtitleCell()
            content.text = "Subtitle cell"
            content.secondaryText = "Secondary text goes underneath"
            cell.contentConfiguration = content
        case (0, 2):
            var content = UIListContentConfiguration.valueCell()
            content.text = "Value cell"
            content.secondaryText = "On the right"
            cell.contentConfiguration = content

        // Images, and the text properties that style each piece.
        case (1, 0):
            var content = cell.defaultContentConfiguration() // the style that fits this table
            content.text = "Wi-Fi"
            content.image = UIImage(systemName: "wifi")
            content.imageProperties.tintColor = .systemBlue
            cell.contentConfiguration = content
        case (1, 1):
            var content = UIListContentConfiguration.subtitleCell()
            content.text = "Battery"
            content.secondaryText = "87% charged"
            content.image = UIImage(systemName: "battery.75percent")
            content.imageProperties.tintColor = .systemGreen
            content.textProperties.font = .preferredFont(forTextStyle: .headline)
            content.secondaryTextProperties.color = .systemGreen
            cell.contentConfiguration = content
        case (1, 2):
            var content = cell.defaultContentConfiguration()
            content.text = "A long title that wraps onto a second line because it needs the room"
            content.textProperties.numberOfLines = 0 // the default is 0: wrap as needed
            content.image = UIImage(systemName: "text.alignleft")
            cell.contentConfiguration = content

        // Accessories, and a background configuration.
        case (2, 0):
            var content = cell.defaultContentConfiguration()
            content.text = "Disclosure indicator"
            cell.contentConfiguration = content
            cell.accessoryType = .disclosureIndicator // "tapping goes somewhere"
        case (2, 1):
            var content = cell.defaultContentConfiguration()
            content.text = "Checkmark"
            cell.contentConfiguration = content
            cell.accessoryType = .checkmark
        default:
            var content = cell.defaultContentConfiguration()
            content.text = "Custom background"
            content.textProperties.color = .white
            cell.contentConfiguration = content
            var background = UIBackgroundConfiguration.listCell()
            background.backgroundColor = .systemIndigo
            cell.backgroundConfiguration = background
        }
        return cell
    }

    public override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        // A configuration is a plain value you can inspect.
        var content = UIListContentConfiguration.valueCell()
        content.text = "Example"
        print("valueCell text: \(content.text ?? ""), secondary: \(content.secondaryText ?? "nil")")
    }
}

// TRY IT: add a row with an image of size 40 by setting
// content.imageProperties.maximumSize and cornerRadius, as a contacts app would.
