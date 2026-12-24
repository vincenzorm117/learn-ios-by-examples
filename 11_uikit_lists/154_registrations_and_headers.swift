// 154: Cell registrations and section headers
//
// Registering a class under a string and casting what comes back with as! is
// easy to get wrong. A CellRegistration ties a cell class to an item type and
// a closure that fills the cell in, with no strings and no casts. Section
// headers are "supplementary views": the layout asks for them with
// boundarySupplementaryItems, and a SupplementaryRegistration makes them.
//
// Run: ./run 154

import UIKit

enum Continent: String, CaseIterable, Sendable {
    case europe = "Europe", asia = "Asia", americas = "Americas"
}

struct City: Hashable, Sendable {
    let name: String
    let country: String
}

public final class Lesson: UIViewController {
    private let cities: [Continent: [City]] = [
        .europe: [City(name: "Lisbon", country: "Portugal"), City(name: "Oslo", country: "Norway"),
                  City(name: "Prague", country: "Czechia"), City(name: "Vienna", country: "Austria")],
        .asia: [City(name: "Kyoto", country: "Japan"), City(name: "Seoul", country: "South Korea"),
                City(name: "Hanoi", country: "Vietnam")],
        .americas: [City(name: "Lima", country: "Peru"), City(name: "Montreal", country: "Canada"),
                    City(name: "Oaxaca", country: "Mexico"), City(name: "Valparaíso", country: "Chile")],
    ]
    private var dataSource: UICollectionViewDiffableDataSource<Continent, City>!

    public override func viewDidLoad() {
        super.viewDidLoad()
        let collectionView = UICollectionView(frame: view.bounds, collectionViewLayout: makeLayout())
        collectionView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(collectionView)

        // A cell registration: cell type, item type, and how to fill one in.
        // No register(_:forCellWithReuseIdentifier:) call is needed.
        let cellRegistration = UICollectionView.CellRegistration<UICollectionViewListCell, City> { cell, _, city in
            var content = UIListContentConfiguration.subtitleCell()
            content.text = city.name
            content.secondaryText = city.country
            // Outside a list layout the cell has no margins of its own.
            content.directionalLayoutMargins = .init(top: 8, leading: 12, bottom: 8, trailing: 12)
            cell.contentConfiguration = content
            var background = UIBackgroundConfiguration.listCell()
            background.backgroundColor = .secondarySystemBackground
            background.cornerRadius = 12
            cell.backgroundConfiguration = background
        }

        // A header registration. The element kind says which supplementary
        // view this is; the section header is the usual one.
        let headerRegistration = UICollectionView.SupplementaryRegistration<UICollectionViewListCell>(
            elementKind: UICollectionView.elementKindSectionHeader
        ) { [weak self] header, _, indexPath in
            guard let continent = self?.dataSource.sectionIdentifier(for: indexPath.section) else { return }
            var content = UIListContentConfiguration.header()
            content.text = continent.rawValue
            content.textProperties.font = .preferredFont(forTextStyle: .title3)
            content.textProperties.color = .label
            header.contentConfiguration = content
            // An opaque background, so cells don't show through the pinned header.
            var background = UIBackgroundConfiguration.clear()
            background.backgroundColor = .systemBackground
            header.backgroundConfiguration = background
        }

        // Each closure now just asks the right registration for a view, typed.
        dataSource = UICollectionViewDiffableDataSource(collectionView: collectionView) { collectionView, indexPath, city in
            collectionView.dequeueConfiguredReusableCell(using: cellRegistration, for: indexPath, item: city)
        }
        dataSource.supplementaryViewProvider = { collectionView, _, indexPath in
            collectionView.dequeueConfiguredReusableSupplementary(using: headerRegistration, for: indexPath)
        }

        var snapshot = NSDiffableDataSourceSnapshot<Continent, City>()
        for continent in Continent.allCases {
            snapshot.appendSections([continent])
            snapshot.appendItems(cities[continent] ?? [], toSection: continent)
        }
        dataSource.apply(snapshot, animatingDifferences: false)
        print("\(snapshot.numberOfSections) sections, \(snapshot.numberOfItems) cities")
    }

    // A two-column grid, with a header on top of each section.
    private func makeLayout() -> UICollectionViewLayout {
        let item = NSCollectionLayoutItem(layoutSize: .init(
            widthDimension: .fractionalWidth(0.5), heightDimension: .fractionalHeight(1)))
        item.contentInsets = .init(top: 4, leading: 4, bottom: 4, trailing: 4)
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: .init(
            widthDimension: .fractionalWidth(1), heightDimension: .absolute(72)), subitems: [item])
        let section = NSCollectionLayoutSection(group: group)
        section.contentInsets = .init(top: 0, leading: 12, bottom: 16, trailing: 12)

        // The header spans the section's width, above its items.
        let header = NSCollectionLayoutBoundarySupplementaryItem(
            layoutSize: .init(widthDimension: .fractionalWidth(1), heightDimension: .estimated(44)),
            elementKind: UICollectionView.elementKindSectionHeader,
            alignment: .top)
        header.pinToVisibleBounds = true // stays at the top while its section scrolls
        section.boundarySupplementaryItems = [header]
        return UICollectionViewCompositionalLayout(section: section)
    }
}

// TRY IT: add a footer that shows how many cities each section has. It needs
// elementKindSectionFooter in three places: the registration, the layout's
// boundary item (alignment .bottom) and the supplementaryViewProvider.
