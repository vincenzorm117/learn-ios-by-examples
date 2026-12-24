// 148: Diffable data sources for tables
//
// With a plain data source, you must tell the table exactly which rows were
// inserted or deleted, and a wrong count crashes the app. A
// UITableViewDiffableDataSource works the other way round: you hand it a
// snapshot of what should be on screen now, and it works out the difference
// from last time and animates it. This is close to how SwiftUI's List
// updates from your data.
//
// Run: ./run 148

import UIKit

// Sections and items must be Hashable: the data source tells them apart by
// hash and ==. Sendable because snapshots may be built off the main actor.
enum Shelf: Hashable, Sendable {
    case toDo, done
}

struct Chore: Hashable, Sendable {
    let id = UUID() // two chores with the same title are still different rows
    var title: String
}

public final class Lesson: UIViewController {
    private let tableView = UITableView(frame: .zero, style: .insetGrouped)
    private var dataSource: UITableViewDiffableDataSource<Shelf, Chore>!
    private var toDo = ["Buy milk", "Walk the dog", "Write a lesson", "Call Grandma"].map { Chore(title: $0) }
    private var done = ["Wake up"].map { Chore(title: $0) }

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGroupedBackground
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "task")

        // The cell provider replaces cellForRowAt: given an item, make its cell.
        dataSource = UITableViewDiffableDataSource(tableView: tableView) { tableView, indexPath, chore in
            let cell = tableView.dequeueReusableCell(withIdentifier: "task", for: indexPath)
            var content = cell.defaultContentConfiguration()
            content.text = chore.title
            cell.contentConfiguration = content
            return cell
        }

        let add = UIButton(configuration: .filled(), primaryAction: UIAction(title: "Add") { [weak self] _ in
            guard let self else { return }
            toDo.insert(Chore(title: "Chore \(toDo.count + done.count + 1)"), at: 0)
            applySnapshot()
        })
        let finish = UIButton(configuration: .tinted(), primaryAction: UIAction(title: "Finish first") { [weak self] _ in
            guard let self, !toDo.isEmpty else { return }
            done.insert(toDo.removeFirst(), at: 0)
            applySnapshot() // the row slides from one section to the other
        })
        let shuffle = UIButton(configuration: .gray(), primaryAction: UIAction(title: "Shuffle") { [weak self] _ in
            self?.toDo.shuffle()
            self?.applySnapshot()
        })
        let buttons = UIStackView(arrangedSubviews: [add, finish, shuffle])
        buttons.spacing = 8
        buttons.distribution = .fillEqually

        for subview in [buttons, tableView] {
            subview.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(subview)
        }
        NSLayoutConstraint.activate([
            buttons.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            buttons.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            buttons.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
            tableView.topAnchor.constraint(equalTo: buttons.bottomAnchor, constant: 8),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
        applySnapshot(animated: false)
    }

    // Describe the whole screen from the data, every time. No index sums.
    private func applySnapshot(animated: Bool = true) {
        var snapshot = NSDiffableDataSourceSnapshot<Shelf, Chore>()
        snapshot.appendSections([.toDo, .done])
        snapshot.appendItems(toDo, toSection: .toDo)
        snapshot.appendItems(done, toSection: .done)
        dataSource.apply(snapshot, animatingDifferences: animated)
        print("snapshot: \(snapshot.numberOfItems(inSection: .toDo)) to do, \(snapshot.numberOfItems(inSection: .done)) done")
    }
}

// TRY IT: give the sections titles. A diffable data source has no
// titleForHeaderInSection to fill in, so subclass
// UITableViewDiffableDataSource and override tableView(_:titleForHeaderInSection:).
