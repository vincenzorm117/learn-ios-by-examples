// 138: UIImageView and SF Symbols
//
// A UIImageView shows a UIImage. SF Symbols, the thousands of icons built
// into iOS, are images too: UIImage(systemName:). A symbol is drawn like
// text, so a SymbolConfiguration sets its point size, weight and colors, and
// it lines up with text of the same size. `contentMode` decides how any image
// fits its view, as .resizable() and .scaledToFit() do in SwiftUI.
//
// Run: ./run 138

import UIKit

public final class Lesson: UIViewController {
    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        // A plain symbol takes the view's tintColor.
        let plain = UIImageView(image: UIImage(systemName: "star.fill"))
        plain.tintColor = .systemYellow
        plain.preferredSymbolConfiguration = .init(pointSize: 44)

        // Weight and scale, like a font.
        let bold = UIImageView(image: UIImage(systemName: "heart",
            withConfiguration: UIImage.SymbolConfiguration(pointSize: 44, weight: .black)))
        bold.tintColor = .systemPink

        // Configurations combine with applying(_:).
        let size = UIImage.SymbolConfiguration(pointSize: 44)
        let palette = size.applying(UIImage.SymbolConfiguration(paletteColors: [.white, .systemBlue]))
        let paletteView = UIImageView(image: UIImage(systemName: "person.crop.circle.fill", withConfiguration: palette))

        let hierarchical = size.applying(UIImage.SymbolConfiguration(hierarchicalColor: .systemPurple))
        let hierarchicalView = UIImageView(image: UIImage(systemName: "square.stack.3d.up.fill", withConfiguration: hierarchical))

        let multicolor = size.applying(UIImage.SymbolConfiguration.preferringMulticolor())
        let multicolorView = UIImageView(image: UIImage(systemName: "rainbow", withConfiguration: multicolor))

        let symbols = UIStackView(arrangedSubviews: [plain, bold, paletteView, hierarchicalView, multicolorView])
        symbols.distribution = .equalSpacing

        // A symbol sized to match the body text, next to a label.
        let textStyle = UIImageView(image: UIImage(systemName: "info.circle",
            withConfiguration: UIImage.SymbolConfiguration(textStyle: .body)))
        let caption = UILabel()
        caption.text = "Sized with textStyle: .body"
        caption.font = .preferredFont(forTextStyle: .body)
        let captionRow = UIStackView(arrangedSubviews: [textStyle, caption])
        captionRow.spacing = 6
        captionRow.alignment = .center
        // Keep the symbol at its own width; the label takes the rest.
        textStyle.setContentHuggingPriority(.required, for: .horizontal)

        // contentMode: the same symbol, drawn as a big picture in a wide box.
        let fit = picture(.scaleAspectFit, "scaleAspectFit")
        let fill = picture(.scaleAspectFill, "scaleAspectFill")
        let stretch = picture(.scaleToFill, "scaleToFill")
        let modes = UIStackView(arrangedSubviews: [fit, fill, stretch])
        modes.axis = .vertical
        modes.spacing = 12

        let stack = UIStackView(arrangedSubviews: [symbols, captionRow, modes])
        stack.axis = .vertical
        stack.spacing = 28
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
        ])

        // A wrong name gives nil, not a crash: check symbol names in the
        // SF Symbols app.
        print("missing symbol: \(UIImage(systemName: "no.such.symbol") == nil ? "nil" : "found")")
    }

    // An image view with a caption in its corner, 120 points tall.
    private func picture(_ mode: UIView.ContentMode, _ name: String) -> UIView {
        let image = UIImageView(image: UIImage(systemName: "mountain.2.fill"))
        image.contentMode = mode
        image.tintColor = .systemTeal
        image.backgroundColor = .secondarySystemBackground
        image.clipsToBounds = true // aspect fill spills over the edges without this
        image.heightAnchor.constraint(equalToConstant: 110).isActive = true
        let label = UILabel()
        label.text = name
        label.font = .preferredFont(forTextStyle: .caption1)
        label.translatesAutoresizingMaskIntoConstraints = false
        image.addSubview(label)
        label.topAnchor.constraint(equalTo: image.topAnchor, constant: 6).isActive = true
        label.leadingAnchor.constraint(equalTo: image.leadingAnchor, constant: 8).isActive = true
        return image
    }
}

// TRY IT: change the bold heart's weight to .ultraLight, then add
// `scale: .large` to its configuration.
