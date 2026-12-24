// 150: UICollectionView
//
// A UICollectionView is a table that can lay its cells out any way at all:
// grids, rows, carousels. It splits the job in two. A data source supplies
// cells, just as for a table, and a separate layout object decides where each
// one goes. UICollectionViewFlowLayout, the oldest layout, flows cells into
// lines like words in a paragraph. SwiftUI's LazyVGrid is the counterpart.
//
// Run: ./run 150

import UIKit

// Collection view cells have no built-in text, so make your own cell.
final class ColorCell: UICollectionViewCell {
    let label = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.layer.cornerRadius = 12 // put things in contentView, not the cell
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(label)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
        ])
    }
    required init?(coder: NSCoder) { fatalError("not used") }
}

public final class Lesson: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate {
    private let count = 60
    private var collectionView: UICollectionView!

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        // The layout: fixed-size items with gaps, and margins round the edge.
        let layout = UICollectionViewFlowLayout()
        layout.itemSize = CGSize(width: 80, height: 80)
        layout.minimumInteritemSpacing = 10 // between items on a line
        layout.minimumLineSpacing = 10      // between lines
        layout.sectionInset = UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)

        collectionView = UICollectionView(frame: view.bounds, collectionViewLayout: layout)
        collectionView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        collectionView.register(ColorCell.self, forCellWithReuseIdentifier: "color")
        collectionView.dataSource = self
        collectionView.delegate = self
        view.addSubview(collectionView)
    }

    public func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        count
    }

    // Collection views say "item" where tables say "row".
    public func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "color", for: indexPath) as! ColorCell
        let hue = CGFloat(indexPath.item) / CGFloat(count)
        cell.contentView.backgroundColor = UIColor(hue: hue, saturation: 0.7, brightness: 0.9, alpha: 1)
        cell.label.text = "\(indexPath.item + 1)"
        return cell
    }

    public func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        print("tapped item \(indexPath.item + 1)")
    }

    public override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        // The layout decides how many fit on a line, and you can ask it
        // where any item goes: here, how many share the first item's top.
        let layout = collectionView.collectionViewLayout
        let tops = (0..<count).map { layout.layoutAttributesForItem(at: IndexPath(item: $0, section: 0))?.frame.minY }
        let perLine = tops.filter { $0 == tops.first }.count
        print("items on the first line: \(perLine)")
    }
}

// TRY IT: rotate the Simulator and count the items on a line. Then set
// layout.scrollDirection = .horizontal.
