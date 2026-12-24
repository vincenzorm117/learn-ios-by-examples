// 152: List layout
//
// A compositional layout can also look exactly like a table:
// UICollectionLayoutListConfiguration gives you plain, grouped, inset grouped
// or sidebar lists, with separators and swipe actions. With
// UICollectionViewListCell, which adds accessories such as a disclosure
// arrow or a checkmark, a collection view can do everything a table can.
// Apple now suggests collection views for new lists.
//
// Run: ./run 152

import UIKit

public final class Lesson: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate {
    private var sections: [[String]] = [
        ["Wi-Fi", "Bluetooth", "Cellular", "Personal Hotspot"],
        ["Notifications", "Sounds", "Focus", "Screen Time"],
    ]
    private let symbols = ["Wi-Fi": "wifi", "Bluetooth": "dot.radiowaves.left.and.right",
                           "Cellular": "antenna.radiowaves.left.and.right", "Personal Hotspot": "personalhotspot",
                           "Notifications": "bell.badge", "Sounds": "speaker.wave.2", "Focus": "moon",
                           "Screen Time": "hourglass"]
    private var checked: Set<String> = ["Wi-Fi"]
    private var collectionView: UICollectionView!

    public override func viewDidLoad() {
        super.viewDidLoad()
        // The list configuration: the look, plus a provider for swipe actions.
        var config = UICollectionLayoutListConfiguration(appearance: .insetGrouped)
        config.showsSeparators = true
        config.trailingSwipeActionsConfigurationProvider = { [weak self] indexPath in
            let remove = UIContextualAction(style: .destructive, title: "Remove") { [weak self] _, _, done in
                guard let self else { return done(false) }
                sections[indexPath.section].remove(at: indexPath.item)
                collectionView.deleteItems(at: [indexPath])
                done(true)
            }
            return UISwipeActionsConfiguration(actions: [remove])
        }
        // A list layout for every section.
        let layout = UICollectionViewCompositionalLayout.list(using: config)

        collectionView = UICollectionView(frame: view.bounds, collectionViewLayout: layout)
        collectionView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        collectionView.register(UICollectionViewListCell.self, forCellWithReuseIdentifier: "row")
        collectionView.dataSource = self
        collectionView.delegate = self
        view.addSubview(collectionView)
    }

    public func numberOfSections(in collectionView: UICollectionView) -> Int { sections.count }

    public func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        sections[section].count
    }

    public func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "row", for: indexPath) as! UICollectionViewListCell
        let name = sections[indexPath.section][indexPath.item]
        // The same content configurations as table cells (lesson 147).
        var content = cell.defaultContentConfiguration()
        content.text = name
        content.image = UIImage(systemName: symbols[name] ?? "gear")
        cell.contentConfiguration = content
        // Accessories are values too. The first section shows checkmarks,
        // the second arrows that suggest a further screen.
        if indexPath.section == 0 {
            cell.accessories = checked.contains(name) ? [.checkmark()] : []
        } else {
            cell.accessories = [.disclosureIndicator(), .label(text: indexPath.item == 0 ? "On" : "")]
        }
        return cell
    }

    // Tap a row in the first section to tick or untick it.
    public func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        collectionView.deselectItem(at: indexPath, animated: true)
        guard indexPath.section == 0 else { return }
        let name = sections[0][indexPath.item]
        if checked.contains(name) { checked.remove(name) } else { checked.insert(name) }
        collectionView.reloadItems(at: [indexPath])
        print("checked: \(checked.sorted())")
    }
}

// TRY IT: change the appearance to .plain, then .sidebar. Then add
// .reorder(displayed: .always) to the second section's accessories.
