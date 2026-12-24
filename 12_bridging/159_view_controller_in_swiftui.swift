// 159: UIViewControllerRepresentable: a whole UIKit screen
//
// Some UIKit features come as view controllers: pickers, mail and message
// composers, the document browser. UIViewControllerRepresentable wraps one
// the same way UIViewRepresentable wraps a view: make, update, and a
// coordinator for its delegate. Here it is UIFontPickerViewController, shown
// in a sheet, handing the chosen font back through a binding.
//
// Run: ./run 159

import SwiftUI
import UIKit

struct FontPicker: UIViewControllerRepresentable {
    @Binding var fontName: String
    // Read from the environment: lets the picker close its own sheet.
    @Environment(\.dismiss) private var dismiss

    func makeUIViewController(context: Context) -> UIFontPickerViewController {
        let configuration = UIFontPickerViewController.Configuration()
        configuration.includeFaces = false // families only, not every weight
        let picker = UIFontPickerViewController(configuration: configuration)
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ picker: UIFontPickerViewController, context: Context) {
        context.coordinator.parent = self // nothing else to update here
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    final class Coordinator: NSObject, UIFontPickerViewControllerDelegate {
        var parent: FontPicker

        init(_ parent: FontPicker) {
            self.parent = parent
        }

        func fontPickerViewControllerDidPickFont(_ picker: UIFontPickerViewController) {
            guard let descriptor = picker.selectedFontDescriptor else { return }
            // Turn the descriptor into a font to learn its name.
            parent.fontName = UIFont(descriptor: descriptor, size: 17).fontName
            print("picked \(parent.fontName)")
            parent.dismiss()
        }

        func fontPickerViewControllerDidCancel(_ picker: UIFontPickerViewController) {
            parent.dismiss()
        }
    }
}

public struct Lesson: View {
    public init() {}

    @State private var fontName = "Georgia"
    @State private var showPicker = false

    public var body: some View {
        VStack(spacing: 24) {
            Text("The quick brown fox jumps over the lazy dog.")
                .font(.custom(fontName, size: 34))
                .multilineTextAlignment(.center)
                .padding()
                .frame(maxWidth: .infinity, minHeight: 220)
                .background(.quaternary, in: .rect(cornerRadius: 16))
            Text(fontName).font(.headline.monospaced())
            Button("Choose a font", systemImage: "textformat") { showPicker = true }
                .buttonStyle(.borderedProminent)
        }
        .padding()
        // The wrapped controller goes in a sheet like any SwiftUI view.
        .sheet(isPresented: $showPicker) {
            FontPicker(fontName: $fontName)
        }
    }
}

// In UIKit you would present the picker with present(_:animated:) and set
// yourself as its delegate. The representable does the same work, in a form
// SwiftUI can place.

#Preview {
    Lesson()
}

// TRY IT: wrap UIColorPickerViewController the same way, and use the picked
// colour for the text. (SwiftUI's ColorPicker, lesson 066, already does
// this; it is good practice.)
