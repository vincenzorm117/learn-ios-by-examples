// 135: UILabel and UIButton
//
// A UILabel shows text that the user can't edit. Use text styles such as
// .body and .headline, not fixed point sizes, so the text follows the user's
// size setting. A UIButton's look comes from a UIButton.Configuration: a
// value, much like a SwiftUI button style, that holds the title, image,
// colors and shape. Change the value and set it again to update the button.
//
// Run: ./run 135

import UIKit

public final class Lesson: UIViewController {
    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        // Labels.
        let title = UILabel()
        title.text = "Labels and buttons"
        title.font = .preferredFont(forTextStyle: .title1)
        title.adjustsFontForContentSizeCategory = true // update when the size setting changes

        let body = UILabel()
        body.text = "A label shows one line unless you set numberOfLines. Zero means as many lines as the text needs, so this one wraps."
        body.font = .preferredFont(forTextStyle: .body)
        body.adjustsFontForContentSizeCategory = true
        body.numberOfLines = 0

        let truncated = UILabel()
        truncated.text = "With one line, long text is cut off at the end with an ellipsis."
        truncated.textColor = .secondaryLabel
        truncated.lineBreakMode = .byTruncatingTail

        // Buttons: the four standard styles.
        let filled = UIButton(configuration: .filled())
        filled.configuration?.title = "Filled"
        let tinted = UIButton(configuration: .tinted())
        tinted.configuration?.title = "Tinted"
        let gray = UIButton(configuration: .gray())
        gray.configuration?.title = "Gray"
        let plain = UIButton(configuration: .plain())
        plain.configuration?.title = "Plain"
        let styles = UIStackView(arrangedSubviews: [filled, tinted, gray, plain])
        styles.distribution = .fillEqually
        styles.spacing = 8

        // Build a configuration first, then make the button from it.
        var config = UIButton.Configuration.filled()
        config.title = "Download"
        config.subtitle = "12 MB"
        config.image = UIImage(systemName: "arrow.down.circle.fill")
        config.imagePlacement = .leading
        config.imagePadding = 10
        config.baseBackgroundColor = .systemGreen
        config.cornerStyle = .capsule
        config.buttonSize = .large
        let download = UIButton(configuration: config)

        // The newer glass look, as in the rest of iOS 26.
        var glass = UIButton.Configuration.glass()
        glass.title = "Glass"
        glass.image = UIImage(systemName: "sparkles")
        glass.imagePadding = 6
        let glassButton = UIButton(configuration: glass)

        // A disabled button greys itself out. Lesson 136 makes buttons do
        // something when tapped.
        let disabled = UIButton(configuration: .bordered())
        disabled.configuration?.title = "Disabled"
        disabled.isEnabled = false

        let stack = UIStackView(arrangedSubviews: [title, body, truncated, styles, download, glassButton, disabled])
        stack.axis = .vertical
        stack.spacing = 20
        stack.alignment = .fill
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])

        // A configuration is a struct: copying it and changing the copy
        // doesn't touch the button until you set it back.
        var copy = download.configuration!
        copy.title = "Copied"
        print("button title: \(download.configuration?.title ?? ""), copy: \(copy.title ?? "")")
    }
}

// TRY IT: give the gray button an image with config.image and move it to the
// top with imagePlacement = .top.
