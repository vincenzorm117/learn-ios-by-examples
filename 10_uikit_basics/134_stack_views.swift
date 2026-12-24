// 134: UIStackView
//
// Most layouts are rows and columns, and writing every constraint for them is
// tedious. A UIStackView makes the constraints for you: give it views and it
// lines them up, like SwiftUI's HStack and VStack. Its `axis`, `spacing`,
// `alignment` and `distribution` decide how. Stacks nest, and a hidden view
// drops out of the stack, closing the gap.
//
// Run: ./run 134

import UIKit

public final class Lesson: UIViewController {
    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        // A row of equal tiles: fillEqually gives each the same width.
        let tiles = UIStackView(arrangedSubviews: [
            tile("1", .systemRed), tile("2", .systemOrange), tile("3", .systemYellow),
        ])
        tiles.axis = .horizontal
        tiles.spacing = 8
        tiles.distribution = .fillEqually

        // A row where each view keeps its natural width, centered vertically.
        // The plain UIView stretches to fill what is left over.
        let avatar = tile("A", .systemIndigo)
        avatar.widthAnchor.constraint(equalToConstant: 60).isActive = true
        let name = UILabel()
        name.text = "Ada Lovelace"
        name.font = .preferredFont(forTextStyle: .headline)
        let stretch = UIView()
        let badge = UILabel()
        badge.text = "NEW"
        badge.textColor = .systemPink
        let row = UIStackView(arrangedSubviews: [avatar, name, stretch, badge])
        row.spacing = 12
        row.alignment = .center

        // The hidden line has no space at all in the stack.
        let hidden = UILabel()
        hidden.text = "You can't see me"
        hidden.isHidden = true

        let note = UILabel()
        note.text = "A vertical stack holds two rows, a hidden label and this text. Change the spacing in one place and everything moves."
        note.numberOfLines = 0
        note.textColor = .secondaryLabel

        // The outer stack: a column with the rows in it.
        let column = UIStackView(arrangedSubviews: [tiles, row, hidden, note])
        column.axis = .vertical
        column.spacing = 24
        column.setCustomSpacing(40, after: row) // one gap can differ

        // Only the outer stack needs constraints of its own.
        column.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(column)
        NSLayoutConstraint.activate([
            column.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            column.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            column.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
            tiles.heightAnchor.constraint(equalToConstant: 100),
            avatar.heightAnchor.constraint(equalToConstant: 60),
        ])

        // Add and remove with addArrangedSubview and removeFromSuperview;
        // the stack updates its constraints. `subviews` would also work, but
        // arrangedSubviews is the list the stack lays out.
        print("column holds \(column.arrangedSubviews.count) views, one hidden")
    }

    // A colored square with a big letter in the middle.
    private func tile(_ text: String, _ color: UIColor) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = .systemFont(ofSize: 28, weight: .bold)
        label.textAlignment = .center
        label.textColor = .white
        label.backgroundColor = color
        label.layer.cornerRadius = 12
        label.clipsToBounds = true // a label's background needs clipping to round
        return label
    }
}

// TRY IT: change the tiles' distribution to .fill and give the first tile a
// width of 50. Then set hidden.isHidden to false.
