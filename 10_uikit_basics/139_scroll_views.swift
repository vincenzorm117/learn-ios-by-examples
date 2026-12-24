// 139: UIScrollView
//
// A UIScrollView shows a window onto content that can be bigger than the
// screen. It needs to know how big that content is: its contentSize. With
// Auto Layout, you pin the content to the scroll view's contentLayoutGuide
// (the content's edges) and set its width from frameLayoutGuide (the visible
// area), and the scroll view works out the content size itself. SwiftUI's
// ScrollView does all of this for you.
//
// Run: ./run 139

import UIKit

public final class Lesson: UIViewController, UIScrollViewDelegate {
    private let scrollView = UIScrollView()
    private let offsetLabel = UILabel()

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        // The content: a tall column of rows.
        let column = UIStackView()
        column.axis = .vertical
        column.spacing = 12
        for number in 1...30 {
            let row = UILabel()
            row.text = "  Row \(number)"
            row.backgroundColor = UIColor.systemBlue.withAlphaComponent(CGFloat(number) / 40 + 0.1)
            row.layer.cornerRadius = 10
            row.clipsToBounds = true
            row.heightAnchor.constraint(equalToConstant: 56).isActive = true
            column.addArrangedSubview(row)
        }

        scrollView.delegate = self // to hear about scrolling
        scrollView.alwaysBounceVertical = true
        offsetLabel.font = .monospacedDigitSystemFont(ofSize: 15, weight: .semibold)
        offsetLabel.textAlignment = .center
        offsetLabel.backgroundColor = .secondarySystemBackground
        offsetLabel.text = "contentOffset.y = 0: scroll the rows"

        for subview in [scrollView, column, offsetLabel] {
            subview.translatesAutoresizingMaskIntoConstraints = false
        }
        view.addSubview(offsetLabel)
        view.addSubview(scrollView)
        scrollView.addSubview(column)

        let content = scrollView.contentLayoutGuide
        let frame = scrollView.frameLayoutGuide
        NSLayoutConstraint.activate([
            // The scroll view itself fills the screen under the label.
            offsetLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            offsetLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            offsetLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            offsetLabel.heightAnchor.constraint(equalToConstant: 36),
            scrollView.topAnchor.constraint(equalTo: offsetLabel.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            // All four edges to the content guide: this sets contentSize.
            column.topAnchor.constraint(equalTo: content.topAnchor, constant: 16),
            column.bottomAnchor.constraint(equalTo: content.bottomAnchor, constant: -16),
            column.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 16),
            column.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -16),
            // The width from the frame guide: as wide as the screen, so it
            // scrolls only up and down.
            column.widthAnchor.constraint(equalTo: frame.widthAnchor, constant: -32),
        ])
    }

    public override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        // 30 rows of 56, 29 gaps of 12, and 16 above and below.
        print("contentSize \(scrollView.contentSize), visible height \(Int(scrollView.bounds.height))")
    }

    // Scrolling moves the scroll view's bounds.origin: contentOffset.
    public func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let y = Int(scrollView.contentOffset.y)
        offsetLabel.text = "contentOffset.y = \(y) of \(Int(scrollView.contentSize.height))"
    }
}

// TRY IT: scroll to row 20 from code, in viewDidAppear, with
// scrollView.setContentOffset(CGPoint(x: 0, y: ...), animated: true).
