// 146: Table cells: dequeuing and reuse
//
// A table with 10,000 rows doesn't make 10,000 cells. It makes enough to fill
// the screen, and when a row scrolls off, its cell goes into a reuse queue to
// show the next row coming on. You register a cell class under an identifier,
// then ask for one with dequeueReusableCell. Because cells are reused, set
// everything about a cell each time, or old content shows up in new rows.
//
// Run: ./run 146

import UIKit

// A custom cell class, counting how many have been made.
final class CountingCell: UITableViewCell {
    static var made = 0 // allowed: like all UIKit views, the class is on the main actor

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        CountingCell.made += 1
        print("made cell #\(CountingCell.made)")
    }
    required init?(coder: NSCoder) { fatalError("not used") }

    // Called just before a used cell is handed out again: undo any one-off
    // state here, such as a highlight or a running image download.
    override func prepareForReuse() {
        super.prepareForReuse()
        accessoryType = .none
    }
}

public final class Lesson: UIViewController, UITableViewDataSource {
    private let rowCount = 10_000
    private let tableView = UITableView()
    private let statusLabel = UILabel()

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        // Register once: "for identifier "row", make CountingCells".
        tableView.register(CountingCell.self, forCellReuseIdentifier: "row")
        tableView.dataSource = self

        statusLabel.textAlignment = .center
        statusLabel.font = .preferredFont(forTextStyle: .headline)
        statusLabel.backgroundColor = .secondarySystemBackground
        for subview in [statusLabel, tableView] {
            subview.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(subview)
        }
        NSLayoutConstraint.activate([
            statusLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            statusLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            statusLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            statusLabel.heightAnchor.constraint(equalToConstant: 44),
            tableView.topAnchor.constraint(equalTo: statusLabel.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
    }

    public func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        rowCount
    }

    public func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // Gives back a cell from the queue, or makes a new one if it is empty.
        let cell = tableView.dequeueReusableCell(withIdentifier: "row", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.text = "Row \(indexPath.row + 1)"
        cell.contentConfiguration = content
        // Set it for every row, both ways: a reused cell may still have the
        // checkmark from the row it showed before. (prepareForReuse above also
        // clears it, so this lesson is protected twice.)
        cell.accessoryType = indexPath.row % 10 == 0 ? .checkmark : .none

        statusLabel.text = "\(rowCount) rows, \(CountingCell.made) cells made"
        return cell
    }
}

// TRY IT: scroll quickly to the bottom. How many cells were made in all?
// Then remove the `: .none` branch (use an if) AND the `accessoryType = .none`
// line in prepareForReuse, scroll again, and look for wrong checkmarks.
