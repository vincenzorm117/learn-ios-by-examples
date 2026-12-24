// 149: Editing tables: swipe actions and reordering
//
// Swipe a row to reveal actions: the delegate returns a
// UISwipeActionsConfiguration of UIContextualActions for each side. For
// reordering, the table enters editing mode (the Edit button), shows drag
// handles, and tells the data source when a row moves, so you move the item
// in your array to match. Change the array first, then tell the table.
//
// Run: ./run 149

import UIKit

public final class Lesson: UIViewController {
    public override func viewDidLoad() {
        super.viewDidLoad()
        // A navigation bar for the title and the Edit button (lesson 142).
        let navigation = UINavigationController(rootViewController: PlaylistController())
        addChild(navigation)
        navigation.view.frame = view.bounds
        navigation.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(navigation.view)
        navigation.didMove(toParent: self)
    }
}

// UITableViewController is a view controller whose view is a table, and
// which is already its data source and delegate.
final class PlaylistController: UITableViewController {
    private var songs = ["Blue Moon", "Clair de Lune", "Fly Me to the Moon", "Moondance",
                         "Harvest Moon", "Moon River", "Walking on the Moon", "Bad Moon Rising"]
    private var favorites: Set<String> = []

    init() {
        super.init(style: .insetGrouped)
        title = "Playlist"
        // editButtonItem toggles isEditing, and its title, for you.
        navigationItem.rightBarButtonItem = editButtonItem
    }
    required init?(coder: NSCoder) { fatalError("not used") }

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "song")
        print("\(songs.count) songs. Swipe a row, or tap Edit to reorder.")
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        songs.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "song", for: indexPath)
        let song = songs[indexPath.row]
        var content = cell.defaultContentConfiguration()
        content.text = song
        content.image = UIImage(systemName: favorites.contains(song) ? "star.fill" : "music.note")
        content.imageProperties.tintColor = favorites.contains(song) ? .systemYellow : .secondaryLabel
        cell.contentConfiguration = content
        return cell
    }

    // MARK: Swipe actions

    // Swipe left: delete, which is red and runs on a full swipe.
    override func tableView(_ tableView: UITableView,
                            trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let delete = UIContextualAction(style: .destructive, title: "Delete") { [weak self] _, _, done in
            guard let self else { return done(false) }
            let removed = songs.remove(at: indexPath.row) // the data first...
            tableView.deleteRows(at: [indexPath], with: .automatic) // ...then the table
            print("deleted \(removed), \(songs.count) left")
            done(true) // tell UIKit the action finished, so it can close the row
        }
        delete.image = UIImage(systemName: "trash")
        return UISwipeActionsConfiguration(actions: [delete])
    }

    // Swipe right: mark as a favorite. A full swipe doesn't run it.
    override func tableView(_ tableView: UITableView,
                            leadingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let song = songs[indexPath.row]
        let isFavorite = favorites.contains(song)
        let favorite = UIContextualAction(style: .normal, title: isFavorite ? "Unstar" : "Star") { [weak self] _, _, done in
            guard let self else { return done(false) }
            if isFavorite { favorites.remove(song) } else { favorites.insert(song) }
            tableView.reloadRows(at: [indexPath], with: .none)
            done(true)
        }
        favorite.backgroundColor = .systemYellow
        favorite.image = UIImage(systemName: isFavorite ? "star.slash" : "star")
        let configuration = UISwipeActionsConfiguration(actions: [favorite])
        configuration.performsFirstActionWithFullSwipe = false
        return configuration
    }

    // MARK: Reordering

    // Implementing this method is what makes the drag handles appear.
    override func tableView(_ tableView: UITableView, moveRowAt source: IndexPath, to destination: IndexPath) {
        // The table has already moved the row on screen: update the data to match.
        let song = songs.remove(at: source.row)
        songs.insert(song, at: destination.row)
        print("moved \(song) to position \(destination.row + 1)")
    }

    // In editing mode, rows show a red delete button too. This removes it
    // there, leaving only the handles, but keeps swipe-to-delete otherwise.
    override func tableView(_ tableView: UITableView,
                            editingStyleForRowAt indexPath: IndexPath) -> UITableViewCell.EditingStyle {
        tableView.isEditing ? .none : .delete
    }
    override func tableView(_ tableView: UITableView, shouldIndentWhileEditingRowAt indexPath: IndexPath) -> Bool {
        false
    }
}

// TRY IT: add a second trailing action, "Share", with style .normal and a
// blue background. Which one is used for a full swipe?
