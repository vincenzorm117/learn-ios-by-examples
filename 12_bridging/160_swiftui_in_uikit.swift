// 160: UIHostingController: SwiftUI inside UIKit
//
// The other direction: an existing UIKit app can add SwiftUI screens one at
// a time. UIHostingController is a view controller whose content is a
// SwiftUI view. Add it as a child to embed it in part of a screen, or push
// or present it like any other controller. This lesson's Lesson is a UIKit
// view controller; the card in the middle is SwiftUI.
//
// Run: ./run 160

import SwiftUI
import UIKit

// Shared state. Both sides change it, SwiftUI reads it, and SwiftUI redraws
// by itself when it changes.
@MainActor
@Observable
final class Counter {
    var value = 0
}

struct CounterCard: View {
    let counter: Counter

    var body: some View {
        VStack(spacing: 8) {
            Text("SwiftUI").font(.caption).foregroundStyle(.secondary)
            Text("\(counter.value)")
                .font(.system(size: 72, weight: .bold, design: .rounded))
                .contentTransition(.numericText())
            Button("Add one in SwiftUI") {
                withAnimation { counter.value += 1 }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding(24)
        .frame(maxWidth: .infinity)
        .background(.blue.opacity(0.12), in: .rect(cornerRadius: 20))
    }
}

public final class Lesson: UIViewController {
    private let counter = Counter()

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        let title = UILabel()
        title.text = "UIKit screen"
        title.font = .preferredFont(forTextStyle: .largeTitle)

        // 1. Make the hosting controller with a SwiftUI view.
        let host = UIHostingController(rootView: CounterCard(counter: counter))
        // Let Auto Layout ask the SwiftUI view for its size.
        host.sizingOptions = .intrinsicContentSize
        host.view.backgroundColor = .clear

        // 2. The three steps for any child view controller: addChild, add
        // its view, didMove(toParent:).
        addChild(host)

        let uikitButton = UIButton(configuration: .gray(), primaryAction: UIAction(title: "Add ten in UIKit") { [counter] _ in
            counter.value += 10 // the SwiftUI card updates
        })
        let pushButton = UIButton(configuration: .plain(), primaryAction: UIAction(title: "Show a SwiftUI screen") { [weak self] _ in
            self?.showDetail()
        })

        let stack = UIStackView(arrangedSubviews: [title, host.view, uikitButton, pushButton])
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

        host.didMove(toParent: self)
        print("children: \(children.map { String(describing: type(of: $0)) })")
    }

    // A hosting controller can also be presented. Here it goes in a sheet,
    // with a UINavigationController so it gets a title bar.
    private func showDetail() {
        let detail = UIHostingController(rootView:
            List(1...20, id: \.self) { Text("SwiftUI row \($0)") }
                .navigationTitle("From UIKit")
        )
        present(UINavigationController(rootViewController: detail), animated: true)
    }
}

// The host app does the reverse for UIKit lessons: it wraps each Lesson view
// controller in a UIViewControllerRepresentable (lesson 159).

// TRY IT: change the card's text when the count passes 50. Notice that the
// UIKit code does not have to tell SwiftUI anything.
