// Worked answers for quiz 11: UIKit lists
//
// There is often more than one good answer. If the checks pass, yours is fine.

import UIKit

// 1 and 2. A table data source for a shopping list in sections. Return the
// number of sections and of rows in each (1), and a cell for each row (2):
// dequeue it with the identifier "item" and show the item's name as the
// text of its default content configuration. (Lessons 145, 146 and 147)
@MainActor
final class ShoppingList: NSObject, UITableViewDataSource {
    let sections: [[String]]

    init(sections: [[String]]) {
        self.sections = sections
    }

    func numberOfSections(in tableView: UITableView) -> Int {
        sections.count
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        sections[section].count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "item", for: indexPath)
    var content = cell.defaultContentConfiguration()
    content.text = sections[indexPath.section][indexPath.row]
    cell.contentConfiguration = content
    return cell
    }
}

// 3. Return a subtitle cell configuration with this title, detail text and
// symbol. (Lesson 147)
@MainActor
func subtitleContent(title: String, detail: String, symbol: String) -> UIListContentConfiguration {
    var content = UIListContentConfiguration.subtitleCell()
    content.text = title
    content.secondaryText = detail
    content.image = UIImage(systemName: symbol)
    return content
}

// 4. Return a value cell configuration: the name on the left, the value on
// the right, and the value in the system green. (Lesson 147)
@MainActor
func valueContent(name: String, value: String) -> UIListContentConfiguration {
    var content = UIListContentConfiguration.valueCell()
    content.text = name
    content.secondaryText = value
    content.secondaryTextProperties.color = .systemGreen
    return content
}

// 5. Build a snapshot with one section for each group, named by the group's
// title, holding its items in order. (Lesson 148)
func makeSnapshot(_ groups: [(title: String, items: [String])]) -> NSDiffableDataSourceSnapshot<String, String> {
    var snapshot = NSDiffableDataSourceSnapshot<String, String>()
    for group in groups {
        snapshot.appendSections([group.title])
        snapshot.appendItems(group.items, toSection: group.title)
    }
    return snapshot
}

// 6. Move the first item of section `from` to the start of section `to`. If
// `from` is empty, return the snapshot unchanged. (Lesson 148)
func moveFirst(in snapshot: NSDiffableDataSourceSnapshot<String, String>, from: String, to: String) -> NSDiffableDataSourceSnapshot<String, String> {
    var snapshot = snapshot
    guard let first = snapshot.itemIdentifiers(inSection: from).first else { return snapshot }
    snapshot.deleteItems([first])
    if let top = snapshot.itemIdentifiers(inSection: to).first {
        snapshot.insertItems([first], beforeItem: top)
    } else {
        snapshot.appendItems([first], toSection: to)
    }
    return snapshot
}

// 7. tableView(_:moveRowAt:to:) has moved a row on screen. Return the array
// with the same move made. (Lesson 149)
func moved(_ items: [String], from source: Int, to destination: Int) -> [String] {
    var items = items
    let item = items.remove(at: source)
    items.insert(item, at: destination)
    return items
}

// 8. Return swipe actions holding one destructive "Delete" action that runs
// `onDelete` and then reports success. A full swipe should not run it.
// (Lesson 149)
@MainActor
func deleteSwipe(onDelete: @escaping @MainActor () -> Void) -> UISwipeActionsConfiguration {
    let delete = UIContextualAction(style: .destructive, title: "Delete") { _, _, done in
        onDelete()
        done(true)
    }
    let configuration = UISwipeActionsConfiguration(actions: [delete])
    configuration.performsFirstActionWithFullSwipe = false
    return configuration
}

// 9. A flow layout has `inset` points on the left and right of each line and
// `spacing` between items. How wide may each item be, to fit exactly
// `columns` on a line in a container this wide? (Lesson 150)
func itemWidth(columns: Int, containerWidth: CGFloat, spacing: CGFloat, inset: CGFloat) -> CGFloat {
    let gaps = spacing * CGFloat(columns - 1)
    return (containerWidth - 2 * inset - gaps) / CGFloat(columns)
}

// 10. Return a flow layout with square items of this side and this spacing
// both between items and between lines. (Lesson 150)
@MainActor
func squareFlowLayout(side: CGFloat, spacing: CGFloat) -> UICollectionViewFlowLayout {
    let layout = UICollectionViewFlowLayout()
    layout.itemSize = CGSize(width: side, height: side)
    layout.minimumInteritemSpacing = spacing
    layout.minimumLineSpacing = spacing
    return layout
}

// 11. Return an item that is 1/columns of its group's width and as tall as
// its group. (Lesson 151)
@MainActor
func gridItem(columns: Int) -> NSCollectionLayoutItem {
    NSCollectionLayoutItem(layoutSize: .init(
        widthDimension: .fractionalWidth(1 / CGFloat(columns)), heightDimension: .fractionalHeight(1)))
}

// 12. Return a section of cards, each 85% of the width and 180 points tall,
// that scrolls sideways and stops with a card in the middle, with 12 points
// between cards. (Lesson 151)
@MainActor
func carouselSection() -> NSCollectionLayoutSection {
    let item = NSCollectionLayoutItem(layoutSize: .init(
        widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1)))
    let group = NSCollectionLayoutGroup.horizontal(layoutSize: .init(
        widthDimension: .fractionalWidth(0.85), heightDimension: .absolute(180)), subitems: [item])
    let section = NSCollectionLayoutSection(group: group)
    section.orthogonalScrollingBehavior = .groupPagingCentered
    section.interGroupSpacing = 12
    return section
}

// 13. Return a compositional layout for a grid of square cells, three to a
// row, with no gaps. (Lesson 151)
@MainActor
func threeColumnGrid() -> UICollectionViewLayout {
    let item = NSCollectionLayoutItem(layoutSize: .init(
        widthDimension: .fractionalWidth(1.0 / 3), heightDimension: .fractionalHeight(1)))
    // Square: the row is as tall as a third of its width.
    let group = NSCollectionLayoutGroup.horizontal(layoutSize: .init(
        widthDimension: .fractionalWidth(1), heightDimension: .fractionalWidth(1.0 / 3)), subitems: [item])
    return UICollectionViewCompositionalLayout(section: NSCollectionLayoutSection(group: group))
}

// 14. Return a list configuration that looks like an inset grouped table,
// with no separators, and with section headers from supplementary views.
// (Lesson 152)
@MainActor
func listConfiguration() -> UICollectionLayoutListConfiguration {
    var config = UICollectionLayoutListConfiguration(appearance: .insetGrouped)
    config.showsSeparators = false
    config.headerMode = .supplementary
    return config
}

// 15. The data behind these items changed, but the cells can stay the same
// kind. Mark them so the visible cells are updated in place. (Lesson 153)
func markChanged(_ snapshot: NSDiffableDataSourceSnapshot<Int, Int>, ids: [Int]) -> NSDiffableDataSourceSnapshot<Int, Int> {
    var snapshot = snapshot
    snapshot.reconfigureItems(ids)
    return snapshot
}

// 16. As 15, but if `needsNewCells` is true, mark them so fresh cells are
// dequeued instead. (Lesson 153)
func markForUpdate(_ snapshot: NSDiffableDataSourceSnapshot<Int, Int>, ids: [Int], needsNewCells: Bool) -> NSDiffableDataSourceSnapshot<Int, Int> {
    var snapshot = snapshot
    if needsNewCells {
        snapshot.reloadItems(ids)
    } else {
        snapshot.reconfigureItems(ids)
    }
    return snapshot
}

// 17. Return a section header for a compositional layout: full width,
// estimated 44 points tall, at the top, and pinned while its section
// scrolls. (Lesson 154)
@MainActor
func sectionHeader() -> NSCollectionLayoutBoundarySupplementaryItem {
    let header = NSCollectionLayoutBoundarySupplementaryItem(
        layoutSize: .init(widthDimension: .fractionalWidth(1), heightDimension: .estimated(44)),
        elementKind: UICollectionView.elementKindSectionHeader,
        alignment: .top)
    header.pinToVisibleBounds = true
    return header
}

// 18. Return a section of full-width rows whose heights are estimated at 60
// points, so each cell can size itself. (Lesson 155)
@MainActor
func selfSizingSection() -> NSCollectionLayoutSection {
    let size = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .estimated(60))
    let item = NSCollectionLayoutItem(layoutSize: size)
    let group = NSCollectionLayoutGroup.vertical(layoutSize: size, subitems: [item])
    return NSCollectionLayoutSection(group: group)
}

// 19. How tall is a label with this text when it wraps within this width?
// Use a label with no line limit and systemLayoutSizeFitting, with the width
// required and the height free. (Lesson 155)
@MainActor
func wrappedHeight(_ text: String, width: CGFloat) -> CGFloat {
    let label = UILabel()
    label.text = text
    label.numberOfLines = 0
    let fitting = label.systemLayoutSizeFitting(
        CGSize(width: width, height: UIView.layoutFittingCompressedSize.height),
        withHorizontalFittingPriority: .required,
        verticalFittingPriority: .fittingSizeLevel)
    return fitting.height
}

// 20. Return the names that contain the query, ignoring case and accents
// and any spaces around the query. An empty query matches every name.
// (Lesson 156)
func search(_ names: [String], for query: String) -> [String] {
    let query = query.trimmingCharacters(in: .whitespaces)
    guard !query.isEmpty else { return names }
    return names.filter { $0.range(of: query, options: [.caseInsensitive, .diacriticInsensitive]) != nil }
}

// 21. As 20, for animals, and keep only those of the chosen kind, unless
// the kind is nil. (Lesson 156)
func search(_ animals: [(name: String, kind: String)], for query: String, kind: String?) -> [String] {
    let ofKind = animals.filter { kind == nil || $0.kind == kind }
    return search(ofKind.map(\.name), for: query) // reuse challenge 20
}

// A small data source for challenge 13's check: `count` empty cells.
@MainActor
final class EmptyCells: NSObject, UICollectionViewDataSource {
    let count: Int
    init(count: Int) { self.count = count }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath)
    }
}

// Lay out a collection view, 300 by 600, with this layout and 9 items, and
// return where each item goes.
@MainActor
func itemFrames(_ layout: UICollectionViewLayout) -> [CGRect] {
    let collectionView = UICollectionView(frame: CGRect(x: 0, y: 0, width: 300, height: 600), collectionViewLayout: layout)
    collectionView.register(UICollectionViewCell.self, forCellWithReuseIdentifier: "cell")
    let source = EmptyCells(count: 9)
    collectionView.dataSource = source
    collectionView.layoutIfNeeded()
    return (0..<9).compactMap { layout.layoutAttributesForItem(at: IndexPath(item: $0, section: 0))?.frame }
}
