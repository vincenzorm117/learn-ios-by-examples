// 151: Compositional layout
//
// UICollectionViewCompositionalLayout builds a layout from three nested
// pieces: items (one cell), groups (a row or column of items) and sections
// (groups repeated). Sizes are given relative to the container: a fraction
// of its width, an absolute number of points, or an estimate. One section can
// also scroll sideways inside a vertical list, as the App Store does.
//
// Run: ./run 151

import UIKit

final class TileCell: UICollectionViewCell {
    let label = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.layer.cornerRadius = 14
        label.font = .preferredFont(forTextStyle: .headline)
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(label)
        label.centerXAnchor.constraint(equalTo: contentView.centerXAnchor).isActive = true
        label.centerYAnchor.constraint(equalTo: contentView.centerYAnchor).isActive = true
    }
    required init?(coder: NSCoder) { fatalError("not used") }
}

public final class Lesson: UIViewController, UICollectionViewDataSource {
    private let counts = [10, 12] // section 0: a carousel, section 1: a grid

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        let collectionView = UICollectionView(frame: view.bounds, collectionViewLayout: makeLayout())
        collectionView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        collectionView.register(TileCell.self, forCellWithReuseIdentifier: "tile")
        collectionView.dataSource = self
        view.addSubview(collectionView)
    }

    // The closure is called for each section, so sections can differ.
    private func makeLayout() -> UICollectionViewLayout {
        UICollectionViewCompositionalLayout { sectionIndex, environment in
            sectionIndex == 0 ? Lesson.carousel() : Lesson.grid(width: environment.container.effectiveContentSize.width)
        }
    }

    // A row of big cards that scrolls sideways and stops on each card.
    private static func carousel() -> NSCollectionLayoutSection {
        // The item fills its group.
        let item = NSCollectionLayoutItem(layoutSize: .init(
            widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1)))
        // The group is 85% of the screen wide, so the next card peeks in.
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: .init(
            widthDimension: .fractionalWidth(0.85), heightDimension: .absolute(180)), subitems: [item])
        let section = NSCollectionLayoutSection(group: group)
        section.orthogonalScrollingBehavior = .groupPagingCentered
        section.interGroupSpacing = 12
        section.contentInsets = .init(top: 16, leading: 0, bottom: 24, trailing: 0)
        return section
    }

    // A grid: three items to a row, each a third of the row's width.
    private static func grid(width: CGFloat) -> NSCollectionLayoutSection {
        let item = NSCollectionLayoutItem(layoutSize: .init(
            widthDimension: .fractionalWidth(1.0 / 3), heightDimension: .fractionalHeight(1)))
        item.contentInsets = .init(top: 5, leading: 5, bottom: 5, trailing: 5) // gaps round each item
        // Square cells: the row is as tall as one item is wide.
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: .init(
            widthDimension: .fractionalWidth(1), heightDimension: .fractionalWidth(1.0 / 3)), subitems: [item])
        let section = NSCollectionLayoutSection(group: group)
        section.contentInsets = .init(top: 0, leading: 11, bottom: 0, trailing: 11)
        print("grid section for a container \(Int(width)) points wide")
        return section
    }

    public func numberOfSections(in collectionView: UICollectionView) -> Int { counts.count }

    public func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        counts[section]
    }

    public func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "tile", for: indexPath) as! TileCell
        let colors: [UIColor] = indexPath.section == 0
            ? [.systemIndigo, .systemPurple, .systemPink]
            : [.systemTeal, .systemGreen, .systemMint, .systemCyan]
        cell.contentView.backgroundColor = colors[indexPath.item % colors.count]
        cell.label.text = indexPath.section == 0 ? "Card \(indexPath.item + 1)" : "\(indexPath.item + 1)"
        return cell
    }
}

// TRY IT: make the grid four across. Then try .continuous for the carousel's
// orthogonalScrollingBehavior and feel the difference.
