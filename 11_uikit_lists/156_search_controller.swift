// 156: UISearchController
//
// A UISearchController adds the standard search bar to a navigation bar.
// It doesn't search anything itself: as the user types, it calls its
// searchResultsUpdater, and you filter your data and apply a new snapshot.
// Scope buttons under the bar narrow the search further. SwiftUI's
// .searchable is the counterpart.
//
// Run: ./run 156

import UIKit

struct Animal: Hashable, Sendable {
    let name: String
    let kind: String // "Mammal", "Bird" or "Fish"
}

// Kept apart from the UI, so it is easy to test on its own.
func filter(_ animals: [Animal], query: String, kind: String?) -> [Animal] {
    let query = query.trimmingCharacters(in: .whitespaces)
    return animals.filter { animal in
        (kind == nil || animal.kind == kind)
            // Ignores case and accents: "eme" finds "Émeu".
            && (query.isEmpty || animal.name.range(of: query, options: [.caseInsensitive, .diacriticInsensitive]) != nil)
    }
}

public final class Lesson: UIViewController {
    public override func viewDidLoad() {
        super.viewDidLoad()
        let navigation = UINavigationController(rootViewController: AnimalsController())
        navigation.navigationBar.prefersLargeTitles = true
        addChild(navigation)
        navigation.view.frame = view.bounds
        navigation.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(navigation.view)
        navigation.didMove(toParent: self)
    }
}

final class AnimalsController: UIViewController, UISearchResultsUpdating {
    private let scopes = ["All", "Mammal", "Bird", "Fish"]
    private let animals: [Animal] = [
        ("Aardvark", "Mammal"), ("Albatross", "Bird"), ("Barracuda", "Fish"), ("Beaver", "Mammal"),
        ("Cod", "Fish"), ("Crow", "Bird"), ("Dolphin", "Mammal"), ("Émeu", "Bird"), ("Flamingo", "Bird"),
        ("Goldfish", "Fish"), ("Hedgehog", "Mammal"), ("Kingfisher", "Bird"), ("Lemur", "Mammal"),
        ("Mackerel", "Fish"), ("Otter", "Mammal"), ("Pelican", "Bird"), ("Salmon", "Fish"), ("Zebra", "Mammal"),
    ].map { Animal(name: $0.0, kind: $0.1) }
    private var dataSource: UICollectionViewDiffableDataSource<Int, Animal>!

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Animals"

        let layout = UICollectionViewCompositionalLayout.list(using: .init(appearance: .insetGrouped))
        let collectionView = UICollectionView(frame: view.bounds, collectionViewLayout: layout)
        collectionView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(collectionView)
        let registration = UICollectionView.CellRegistration<UICollectionViewListCell, Animal> { cell, _, animal in
            var content = UIListContentConfiguration.valueCell()
            content.text = animal.name
            content.secondaryText = animal.kind
            cell.contentConfiguration = content
        }
        dataSource = UICollectionViewDiffableDataSource(collectionView: collectionView) { collectionView, indexPath, animal in
            collectionView.dequeueConfiguredReusableCell(using: registration, for: indexPath, item: animal)
        }

        // nil: show the results in this same screen, not a separate one.
        let search = UISearchController(searchResultsController: nil)
        search.searchResultsUpdater = self
        search.obscuresBackgroundDuringPresentation = false // the list stays usable while typing
        search.searchBar.placeholder = "Search animals"
        search.searchBar.scopeButtonTitles = scopes
        search.scopeBarActivation = .onSearchActivation
        navigationItem.searchController = search
        navigationItem.hidesSearchBarWhenScrolling = false // show it from the start
        // Under the title, with room for the scope buttons. Leave this out
        // and an iPhone puts the search field at the bottom of the screen,
        // within reach of a thumb, but without the scope buttons.
        navigationItem.preferredSearchBarPlacement = .stacked

        show(animals)
    }

    // Called on every keystroke, scope change and cancel.
    func updateSearchResults(for searchController: UISearchController) {
        let bar = searchController.searchBar
        let scope = bar.selectedScopeButtonIndex
        let results = filter(animals, query: bar.text ?? "", kind: scope == 0 ? nil : scopes[scope])
        print("\"\(bar.text ?? "")\" in \(scopes[scope]): \(results.count) found")
        show(results)
    }

    private func show(_ list: [Animal]) {
        var snapshot = NSDiffableDataSourceSnapshot<Int, Animal>()
        snapshot.appendSections([0])
        snapshot.appendItems(list)
        dataSource.apply(snapshot, animatingDifferences: true)
    }
}

// TRY IT: when nothing matches, show a message instead of an empty list.
// Look up contentUnavailableConfiguration on UIViewController.
