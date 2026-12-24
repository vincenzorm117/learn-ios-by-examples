// 155: Self-sizing cells
//
// Rows with text of different lengths need different heights. Give the
// layout an estimated height, and pin the cell's content to its contentView
// on all four sides with Auto Layout: the cell then measures itself. When a
// cell's content changes later, collection views resize it by themselves
// (selfSizingInvalidation, on by default). Tap a note to expand it.
//
// Run: ./run 155

import UIKit

final class NoteCell: UICollectionViewCell {
    private let titleLabel = UILabel()
    private let bodyLabel = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.backgroundColor = .secondarySystemBackground
        contentView.layer.cornerRadius = 14
        titleLabel.font = .preferredFont(forTextStyle: .headline)
        bodyLabel.font = .preferredFont(forTextStyle: .body)
        bodyLabel.textColor = .secondaryLabel
        bodyLabel.numberOfLines = 2

        let stack = UIStackView(arrangedSubviews: [titleLabel, bodyLabel])
        stack.axis = .vertical
        stack.spacing = 4
        stack.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(stack)
        // All four edges: the content's height decides the cell's height.
        // Leave out the bottom constraint and every cell gets the estimate.
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            stack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 14),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -14),
        ])
    }
    required init?(coder: NSCoder) { fatalError("not used") }

    func show(title: String, body: String, expanded: Bool) {
        titleLabel.text = title
        bodyLabel.text = body
        bodyLabel.numberOfLines = expanded ? 0 : 2 // the change that resizes the cell
    }
}

public final class Lesson: UIViewController, UICollectionViewDelegate {
    private let notes: [(title: String, body: String)] = [
        ("Short", "One line."),
        ("Medium", "This note is a little longer, so it wraps onto a second line on most phones."),
        ("Long", "This one goes on for a while. Collapsed, it shows two lines and an ellipsis. Tap it, and the cell grows to fit all of the text, animating as it goes, because the cell measures itself again whenever its constraints change."),
        ("Shopping", "Eggs, flour, butter, sugar, lemons, vanilla, baking powder, milk, and something for dinner on Thursday."),
        ("Quote", "\"Simplicity is prerequisite for reliability.\" Edsger W. Dijkstra"),
    ]
    private var expanded: Set<Int> = []
    private var dataSource: UICollectionViewDiffableDataSource<Int, Int>!
    private var collectionView: UICollectionView!

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        // Estimated heights: the layout starts with 60 and asks each cell.
        let size = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .estimated(60))
        let item = NSCollectionLayoutItem(layoutSize: size)
        let group = NSCollectionLayoutGroup.vertical(layoutSize: size, subitems: [item])
        let section = NSCollectionLayoutSection(group: group)
        section.interGroupSpacing = 10
        section.contentInsets = .init(top: 16, leading: 16, bottom: 16, trailing: 16)
        collectionView = UICollectionView(frame: view.bounds,
                                          collectionViewLayout: UICollectionViewCompositionalLayout(section: section))
        collectionView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        collectionView.delegate = self
        view.addSubview(collectionView)

        let registration = UICollectionView.CellRegistration<NoteCell, Int> { [weak self] cell, _, index in
            guard let self else { return }
            cell.show(title: notes[index].title, body: notes[index].body, expanded: expanded.contains(index))
        }
        dataSource = UICollectionViewDiffableDataSource(collectionView: collectionView) { collectionView, indexPath, index in
            collectionView.dequeueConfiguredReusableCell(using: registration, for: indexPath, item: index)
        }
        var snapshot = NSDiffableDataSourceSnapshot<Int, Int>()
        snapshot.appendSections([0])
        snapshot.appendItems(Array(notes.indices))
        dataSource.apply(snapshot, animatingDifferences: false)
    }

    public override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        let heights = collectionView.indexPathsForVisibleItems.sorted()
            .compactMap { collectionView.cellForItem(at: $0)?.frame.height }
        print("cell heights: \(heights.map { Int($0) })")
    }

    // Tap: flip the note's state and reconfigure its cell (lesson 153).
    public func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let index = dataSource.itemIdentifier(for: indexPath) else { return }
        if expanded.contains(index) { expanded.remove(index) } else { expanded.insert(index) }
        var snapshot = dataSource.snapshot()
        snapshot.reconfigureItems([index])
        dataSource.apply(snapshot, animatingDifferences: true)
    }
}

// TRY IT: comment out the stack's bottom constraint. What height does every
// cell get, and what happens to the long note's text?
