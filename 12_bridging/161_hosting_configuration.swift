// 161: UIHostingConfiguration: SwiftUI cells in a collection view
//
// Inside a UICollectionView or UITableView, a hosting controller per cell
// would be heavy. Instead, set a cell's contentConfiguration to a
// UIHostingConfiguration: a SwiftUI view as the cell's content, sized by
// SwiftUI, with UIKit still doing the scrolling, reuse and selection. You
// keep the list machinery of section 11 and write the cell in SwiftUI.
//
// Run: ./run 161

import SwiftUI
import UIKit

struct Planet: Hashable {
    let name: String
    let moons: Int
    let color: Color
}

let planets = [
    Planet(name: "Mercury", moons: 0, color: .gray), Planet(name: "Venus", moons: 0, color: .orange),
    Planet(name: "Earth", moons: 1, color: .blue), Planet(name: "Mars", moons: 2, color: .red),
    Planet(name: "Jupiter", moons: 95, color: .brown), Planet(name: "Saturn", moons: 146, color: .yellow),
    Planet(name: "Uranus", moons: 28, color: .cyan), Planet(name: "Neptune", moons: 16, color: .indigo),
]

public final class Lesson: UIViewController {
    private var dataSource: UICollectionViewDiffableDataSource<Int, Planet>!

    public override func viewDidLoad() {
        super.viewDidLoad()

        // An ordinary UIKit list layout (lesson 152).
        let layout = UICollectionViewCompositionalLayout.list(using: .init(appearance: .insetGrouped))
        let collectionView = UICollectionView(frame: view.bounds, collectionViewLayout: layout)
        collectionView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(collectionView)

        // The cell registration (lesson 154) fills each cell. Its content is
        // SwiftUI.
        let registration = UICollectionView.CellRegistration<UICollectionViewListCell, Planet> { cell, _, planet in
            cell.contentConfiguration = UIHostingConfiguration {
                HStack(spacing: 14) {
                    Circle()
                        .fill(planet.color.gradient)
                        .frame(width: 36, height: 36)
                    VStack(alignment: .leading) {
                        Text(planet.name).font(.headline)
                        Text(planet.moons == 1 ? "1 moon" : "\(planet.moons) moons")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    // A SwiftUI bar chart of moons, scaled to Saturn's 146.
                    Capsule()
                        .fill(planet.color.opacity(0.6))
                        .frame(width: max(4, 80 * CGFloat(planet.moons) / 146), height: 8)
                }
            }
            .margins(.vertical, 8) // SwiftUI content, UIKit-style cell margins
            cell.accessories = [.disclosureIndicator()] // UIKit accessories still work
        }

        dataSource = UICollectionViewDiffableDataSource(collectionView: collectionView) { collectionView, indexPath, planet in
            collectionView.dequeueConfiguredReusableCell(using: registration, for: indexPath, item: planet)
        }

        var snapshot = NSDiffableDataSourceSnapshot<Int, Planet>()
        snapshot.appendSections([0])
        snapshot.appendItems(planets)
        dataSource.apply(snapshot, animatingDifferences: false)
        print("showing \(snapshot.numberOfItems) planets")
    }
}

// The SwiftUI view in a cell can use @State and animations, but its data
// should come from the item. A cell is reused for other items as you scroll,
// and its configuration is set again each time.

// TRY IT: add a .background { } to the UIHostingConfiguration with a soft
// tint of the planet's colour.
