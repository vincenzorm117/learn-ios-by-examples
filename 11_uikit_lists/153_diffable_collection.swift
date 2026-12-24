// 153: Diffable data sources for collections
//
// Collection views take diffable data sources too, built from snapshots as
// in lesson 148. Apple's advice is to put only identifiers in the snapshot
// and keep the data itself in a model store. Then, when an item's data
// changes but not its identity, you mark it in the snapshot. reconfigureItems
// updates the cell already on screen, which is quick. reloadItems throws that
// cell away and dequeues a fresh one. Watch the terminal for the difference.
//
// Run: ./run 153

import UIKit

struct Fruit: Identifiable {
    let id: Int
    var name: String
    var likes = 0
}

// A list cell with a serial number, to tell cell objects apart.
final class NumberedCell: UICollectionViewListCell {
    static var made = 0
    let number: Int

    override init(frame: CGRect) {
        NumberedCell.made += 1
        number = NumberedCell.made
        super.init(frame: frame)
    }
    required init?(coder: NSCoder) { fatalError("not used") }
}

public final class Lesson: UIViewController {
    // The model store: the real data, by identifier.
    private var fruits: [Int: Fruit] = [:]
    private var order: [Int] = []
    // Items are Int identifiers, which are Hashable and Sendable already.
    private var dataSource: UICollectionViewDiffableDataSource<Int, Int>!
    private var collectionView: UICollectionView!
    private var useReload = false

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGroupedBackground
        for (index, name) in ["Apple", "Banana", "Cherry", "Grape", "Kiwi", "Lemon", "Mango", "Pear"].enumerated() {
            fruits[index] = Fruit(id: index, name: name)
            order.append(index)
        }

        let layout = UICollectionViewCompositionalLayout.list(using: .init(appearance: .insetGrouped))
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.register(NumberedCell.self, forCellWithReuseIdentifier: "fruit")
        collectionView.delegate = self

        // Look up the data for each identifier when the cell is filled in.
        dataSource = UICollectionViewDiffableDataSource(collectionView: collectionView) { [weak self] collectionView, indexPath, id in
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "fruit", for: indexPath) as! NumberedCell
            guard let fruit = self?.fruits[id] else { return cell }
            var content = cell.defaultContentConfiguration()
            content.text = fruit.name
            content.secondaryText = String(repeating: "♥", count: fruit.likes)
            content.prefersSideBySideTextAndSecondaryText = true
            cell.contentConfiguration = content
            // Which cell object is this? A reconfigure keeps it; a reload doesn't.
            print("  \(fruit.name) shown in cell #\(cell.number)")
            return cell
        }

        let mode = UISegmentedControl(items: ["reconfigureItems", "reloadItems"])
        mode.selectedSegmentIndex = 0
        mode.addAction(UIAction { [weak self] action in
            self?.useReload = (action.sender as? UISegmentedControl)?.selectedSegmentIndex == 1
        }, for: .valueChanged)
        let hint = UILabel()
        hint.text = "Tap a fruit to like it."
        hint.textColor = .secondaryLabel
        let sort = UIButton(configuration: .tinted(), primaryAction: UIAction(title: "Sort by likes") { [weak self] _ in
            self?.sortByLikes()
        })
        let top = UIStackView(arrangedSubviews: [mode, hint, sort])
        top.axis = .vertical
        top.spacing = 10

        for subview in [top, collectionView!] {
            subview.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(subview)
        }
        NSLayoutConstraint.activate([
            top.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            top.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            top.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
            collectionView.topAnchor.constraint(equalTo: top.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])

        var snapshot = NSDiffableDataSourceSnapshot<Int, Int>()
        snapshot.appendSections([0])
        snapshot.appendItems(order)
        dataSource.apply(snapshot, animatingDifferences: false)
    }

    // A like changes the data but not the identity, so the snapshot's items
    // are the same. Without marking the item, nothing would update.
    fileprivate func like(_ id: Int) {
        fruits[id]?.likes += 1
        var snapshot = dataSource.snapshot()
        if useReload {
            snapshot.reloadItems([id])
        } else {
            snapshot.reconfigureItems([id])
        }
        print(useReload ? "reloadItems:" : "reconfigureItems:")
        dataSource.apply(snapshot, animatingDifferences: true)
    }

    // The order changes, so build a new list of identifiers: the rows move.
    private func sortByLikes() {
        var snapshot = dataSource.snapshot()
        let sorted = order.sorted { (fruits[$0]?.likes ?? 0) > (fruits[$1]?.likes ?? 0) }
        snapshot.deleteItems(order)
        snapshot.appendItems(sorted)
        order = sorted
        dataSource.apply(snapshot, animatingDifferences: true)
    }
}

extension Lesson: UICollectionViewDelegate {
    public func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        collectionView.deselectItem(at: indexPath, animated: true)
        if let id = dataSource.itemIdentifier(for: indexPath) {
            like(id)
        }
    }
}

// TRY IT: add a "Rename" swipe action that changes a fruit's name. Which of
// the two calls should it use, and why doesn't it need a new identifier?
