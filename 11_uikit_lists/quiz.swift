// Quiz 11: UIKit lists (lessons 145-156)
//
// Replace each todo() with your own code, then run: ./quiz 11
// Check just one challenge, such as number 3: ./quiz 11 3
// Worked answers: quiz_answers.swift, next to this file

import QuizSupport // todo(), check() and expect()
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
        todo()
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        todo()
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        todo()
    }
}

// 3. Return a subtitle cell configuration with this title, detail text and
// symbol. (Lesson 147)
@MainActor
func subtitleContent(title: String, detail: String, symbol: String) -> UIListContentConfiguration {
    todo()
}

// 4. Return a value cell configuration: the name on the left, the value on
// the right, and the value in the system green. (Lesson 147)
@MainActor
func valueContent(name: String, value: String) -> UIListContentConfiguration {
    todo()
}

// 5. Build a snapshot with one section for each group, named by the group's
// title, holding its items in order. (Lesson 148)
func makeSnapshot(_ groups: [(title: String, items: [String])]) -> NSDiffableDataSourceSnapshot<String, String> {
    todo()
}

// 6. Move the first item of section `from` to the start of section `to`. If
// `from` is empty, return the snapshot unchanged. (Lesson 148)
func moveFirst(in snapshot: NSDiffableDataSourceSnapshot<String, String>, from: String, to: String) -> NSDiffableDataSourceSnapshot<String, String> {
    todo()
}

// 7. tableView(_:moveRowAt:to:) has moved a row on screen. Return the array
// with the same move made. (Lesson 149)
func moved(_ items: [String], from source: Int, to destination: Int) -> [String] {
    todo()
}

// 8. Return swipe actions holding one destructive "Delete" action that runs
// `onDelete` and then reports success. A full swipe should not run it.
// (Lesson 149)
@MainActor
func deleteSwipe(onDelete: @escaping @MainActor () -> Void) -> UISwipeActionsConfiguration {
    todo()
}

// 9. A flow layout has `inset` points on the left and right of each line and
// `spacing` between items. How wide may each item be, to fit exactly
// `columns` on a line in a container this wide? (Lesson 150)
func itemWidth(columns: Int, containerWidth: CGFloat, spacing: CGFloat, inset: CGFloat) -> CGFloat {
    todo()
}

// 10. Return a flow layout with square items of this side and this spacing
// both between items and between lines. (Lesson 150)
@MainActor
func squareFlowLayout(side: CGFloat, spacing: CGFloat) -> UICollectionViewFlowLayout {
    todo()
}

// 11. Return an item that is 1/columns of its group's width and as tall as
// its group. (Lesson 151)
@MainActor
func gridItem(columns: Int) -> NSCollectionLayoutItem {
    todo()
}

// 12. Return a section of cards, each 85% of the width and 180 points tall,
// that scrolls sideways and stops with a card in the middle, with 12 points
// between cards. (Lesson 151)
@MainActor
func carouselSection() -> NSCollectionLayoutSection {
    todo()
}

// 13. Return a compositional layout for a grid of square cells, three to a
// row, with no gaps. (Lesson 151)
@MainActor
func threeColumnGrid() -> UICollectionViewLayout {
    todo()
}

// 14. Return a list configuration that looks like an inset grouped table,
// with no separators, and with section headers from supplementary views.
// (Lesson 152)
@MainActor
func listConfiguration() -> UICollectionLayoutListConfiguration {
    todo()
}

// 15. The data behind these items changed, but the cells can stay the same
// kind. Mark them so the visible cells are updated in place. (Lesson 153)
func markChanged(_ snapshot: NSDiffableDataSourceSnapshot<Int, Int>, ids: [Int]) -> NSDiffableDataSourceSnapshot<Int, Int> {
    todo()
}

// 16. As 15, but if `needsNewCells` is true, mark them so fresh cells are
// dequeued instead. (Lesson 153)
func markForUpdate(_ snapshot: NSDiffableDataSourceSnapshot<Int, Int>, ids: [Int], needsNewCells: Bool) -> NSDiffableDataSourceSnapshot<Int, Int> {
    todo()
}

// 17. Return a section header for a compositional layout: full width,
// estimated 44 points tall, at the top, and pinned while its section
// scrolls. (Lesson 154)
@MainActor
func sectionHeader() -> NSCollectionLayoutBoundarySupplementaryItem {
    todo()
}

// 18. Return a section of full-width rows whose heights are estimated at 60
// points, so each cell can size itself. (Lesson 155)
@MainActor
func selfSizingSection() -> NSCollectionLayoutSection {
    todo()
}

// 19. How tall is a label with this text when it wraps within this width?
// Use a label with no line limit and systemLayoutSizeFitting, with the width
// required and the height free. (Lesson 155)
@MainActor
func wrappedHeight(_ text: String, width: CGFloat) -> CGFloat {
    todo()
}

// 20. Return the names that contain the query, ignoring case and accents
// and any spaces around the query. An empty query matches every name.
// (Lesson 156)
func search(_ names: [String], for query: String) -> [String] {
    todo()
}

// 21. As 20, for animals, and keep only those of the chosen kind, unless
// the kind is nil. (Lesson 156)
func search(_ animals: [(name: String, kind: String)], for query: String, kind: String?) -> [String] {
    todo()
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

// ---------------------------------------------------------------------------
// The checks for your answers. There is nothing to change below.
// ---------------------------------------------------------------------------

check(1, "ShoppingList counts") {
    let list = ShoppingList(sections: [["Milk", "Eggs"], ["Apples", "Pears", "Plums"]])
    let table = UITableView()
    expect(list.numberOfSections(in: table), 2)
    expect(list.tableView(table, numberOfRowsInSection: 0), 2)
    expect(list.tableView(table, numberOfRowsInSection: 1), 3)
}

check(2, "ShoppingList cells") {
    let list = ShoppingList(sections: [["Milk", "Eggs"], ["Apples", "Pears", "Plums"]])
    let table = UITableView(frame: CGRect(x: 0, y: 0, width: 300, height: 600))
    table.register(UITableViewCell.self, forCellReuseIdentifier: "item")
    table.dataSource = list
    let cell = list.tableView(table, cellForRowAt: IndexPath(row: 1, section: 1))
    expect((cell.contentConfiguration as? UIListContentConfiguration)?.text, "Pears")
    expect(cell.reuseIdentifier, "item")
}

check(3, "subtitleContent") {
    let content = subtitleContent(title: "Battery", detail: "87%", symbol: "battery.75percent")
    expect(content.text, "Battery")
    expect(content.secondaryText, "87%")
    expect(content.image != nil, "expected an image")
    // A subtitle cell puts the secondary text under the text.
    var expected = UIListContentConfiguration.subtitleCell()
    expected.text = "Battery"
    expected.secondaryText = "87%"
    expected.image = content.image
    expect(content == expected, "expected a subtitleCell() configuration")
}

check(4, "valueContent") {
    let content = valueContent(name: "Version", value: "26.0")
    var expected = UIListContentConfiguration.valueCell()
    expected.text = "Version"
    expected.secondaryText = "26.0"
    expected.secondaryTextProperties.color = .systemGreen
    expect(content == expected, "expected a valueCell() with green secondary text")
}

check(5, "makeSnapshot") {
    let snapshot = makeSnapshot([("Fruit", ["Apple", "Pear"]), ("Veg", ["Leek"]), ("Empty", [])])
    expect(snapshot.sectionIdentifiers, ["Fruit", "Veg", "Empty"])
    expect(snapshot.itemIdentifiers(inSection: "Fruit"), ["Apple", "Pear"])
    expect(snapshot.itemIdentifiers(inSection: "Veg"), ["Leek"])
    expect(snapshot.numberOfItems, 3)
}

check(6, "moveFirst") {
    var snapshot = NSDiffableDataSourceSnapshot<String, String>()
    snapshot.appendSections(["To do", "Done"])
    snapshot.appendItems(["Shop", "Cook"], toSection: "To do")
    let once = moveFirst(in: snapshot, from: "To do", to: "Done")
    expect(once.itemIdentifiers(inSection: "To do"), ["Cook"])
    expect(once.itemIdentifiers(inSection: "Done"), ["Shop"])
    let twice = moveFirst(in: once, from: "To do", to: "Done")
    expect(twice.itemIdentifiers(inSection: "Done"), ["Cook", "Shop"])
    let none = moveFirst(in: twice, from: "To do", to: "Done")
    expect(none.itemIdentifiers, ["Cook", "Shop"])
}

check(7, "moved") {
    expect(moved(["a", "b", "c", "d"], from: 0, to: 2), ["b", "c", "a", "d"])
    expect(moved(["a", "b", "c", "d"], from: 3, to: 0), ["d", "a", "b", "c"])
    expect(moved(["a", "b"], from: 1, to: 1), ["a", "b"])
}

check(8, "deleteSwipe") {
    var deleted = false
    let configuration = deleteSwipe { deleted = true }
    expect(configuration.actions.count, 1)
    expect(configuration.actions.first?.style, .destructive)
    expect(configuration.actions.first?.title, "Delete")
    expect(configuration.performsFirstActionWithFullSwipe, false)
    var succeeded: Bool?
    if let action = configuration.actions.first {
        action.handler(action, UIView()) { succeeded = $0 }
    }
    expect(deleted, true)
    expect(succeeded, true)
}

check(9, "itemWidth") {
    expect(itemWidth(columns: 3, containerWidth: 320, spacing: 10, inset: 0), 100)
    expect(itemWidth(columns: 4, containerWidth: 402, spacing: 10, inset: 16), 85)
    expect(itemWidth(columns: 1, containerWidth: 300, spacing: 10, inset: 20), 260)
}

check(10, "squareFlowLayout") {
    let layout = squareFlowLayout(side: 80, spacing: 6)
    expect(layout.itemSize, CGSize(width: 80, height: 80))
    expect(layout.minimumInteritemSpacing, 6)
    expect(layout.minimumLineSpacing, 6)
}

check(11, "gridItem") {
    let size = gridItem(columns: 4).layoutSize
    expect(size.widthDimension.isFractionalWidth, true)
    expect(Double(size.widthDimension.dimension), 0.25, within: 0.0001)
    expect(size.heightDimension.isFractionalHeight, true)
    expect(size.heightDimension.dimension, 1)
}

check(12, "carouselSection") {
    let section = carouselSection()
    expect(section.orthogonalScrollingBehavior, .groupPagingCentered)
    expect(section.interGroupSpacing, 12)
    let groupSize = itemFrames(UICollectionViewCompositionalLayout(section: section)).first?.size
    expect(groupSize, CGSize(width: 255, height: 180))
}

check(13, "threeColumnGrid") {
    let frames = itemFrames(threeColumnGrid())
    expect(frames.count, 9)
    expect(frames.first, CGRect(x: 0, y: 0, width: 100, height: 100))
    expect(frames.dropFirst(4).first, CGRect(x: 100, y: 100, width: 100, height: 100))
    expect(frames.last, CGRect(x: 200, y: 200, width: 100, height: 100))
}

check(14, "listConfiguration") {
    let config = listConfiguration()
    expect(config.appearance, .insetGrouped)
    expect(config.showsSeparators, false)
    expect(config.headerMode, .supplementary)
}

check(15, "markChanged") {
    var snapshot = NSDiffableDataSourceSnapshot<Int, Int>()
    snapshot.appendSections([0])
    snapshot.appendItems([1, 2, 3])
    let marked = markChanged(snapshot, ids: [2, 3])
    expect(marked.reconfiguredItemIdentifiers, [2, 3])
    expect(marked.reloadedItemIdentifiers, [])
    expect(marked.itemIdentifiers, [1, 2, 3])
}

check(16, "markForUpdate") {
    var snapshot = NSDiffableDataSourceSnapshot<Int, Int>()
    snapshot.appendSections([0])
    snapshot.appendItems([1, 2, 3])
    let fresh = markForUpdate(snapshot, ids: [1], needsNewCells: true)
    expect(fresh.reloadedItemIdentifiers, [1])
    expect(fresh.reconfiguredItemIdentifiers, [])
    let inPlace = markForUpdate(snapshot, ids: [1], needsNewCells: false)
    expect(inPlace.reconfiguredItemIdentifiers, [1])
    expect(inPlace.reloadedItemIdentifiers, [])
}

check(17, "sectionHeader") {
    let header = sectionHeader()
    expect(header.elementKind, UICollectionView.elementKindSectionHeader)
    expect(header.alignment, .top)
    expect(header.pinToVisibleBounds, true)
    expect(header.layoutSize.widthDimension.isFractionalWidth, true)
    expect(header.layoutSize.widthDimension.dimension, 1)
    expect(header.layoutSize.heightDimension.isEstimated, true)
    expect(header.layoutSize.heightDimension.dimension, 44)
}

check(18, "selfSizingSection") {
    let frames = itemFrames(UICollectionViewCompositionalLayout(section: selfSizingSection()))
    expect(frames.first?.width, 300)
    expect(frames.first?.height, 60) // empty cells keep the estimate
    expect(frames.dropFirst().first?.minY, 60)
}

check(19, "wrappedHeight") {
    let short = wrappedHeight("Hi", width: 200)
    let long = wrappedHeight(String(repeating: "Lots of words here. ", count: 10), width: 200)
    expect(short > 0, "a line of text has some height")
    expect(long > short * 4, "long text should wrap onto many lines, but got \(long) against \(short)")
    expect(wrappedHeight("Hi", width: 100), short)
}

check(20, "search names") {
    let names = ["Émeu", "Emerald", "Lemur", "Otter"]
    expect(search(names, for: "eme"), ["Émeu", "Emerald"])
    expect(search(names, for: " EMU "), ["Lemur"])
    expect(search(names, for: "rald"), ["Emerald"])
    expect(search(names, for: ""), names)
    expect(search(names, for: "  "), names)
}

check(21, "search animals") {
    let animals = [(name: "Crow", kind: "Bird"), (name: "Cod", kind: "Fish"), (name: "Corgi", kind: "Mammal"),
                   (name: "Pelican", kind: "Bird")]
    expect(search(animals, for: "co", kind: nil), ["Cod", "Corgi"])
    expect(search(animals, for: "", kind: "Bird"), ["Crow", "Pelican"])
    expect(search(animals, for: "C", kind: "Bird"), ["Crow", "Pelican"])
    expect(search(animals, for: "x", kind: "Fish"), [])
}

finish()
