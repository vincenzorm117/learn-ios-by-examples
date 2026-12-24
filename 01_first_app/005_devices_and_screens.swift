// 005: Devices and screens
//
// iPhones and iPads come in many sizes. Layout works in points, not pixels:
// a point is 2 or 3 pixels, the display scale. SwiftUI gives you the facts
// that matter through the environment, such as size classes (compact or
// regular) and displayScale. UIKit has the same facts as traits on a
// UITraitCollection, and the screen itself as a UIScreen.
//
// Run: ./run 5

import SwiftUI
import UIKit

public struct Lesson: View {
    public init() {}

    // SwiftUI's view of the device: read from the environment (lesson 045).
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(\.verticalSizeClass) private var verticalSizeClass
    @Environment(\.displayScale) private var displayScale
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    // UIKit's view: the screen of the window scene we are in. (UIScreen.main
    // is deprecated, because an app can show windows on more than one screen.)
    private var screen: UIScreen? {
        (UIApplication.shared.connectedScenes.first as? UIWindowScene)?.screen
    }

    public var body: some View {
        let device = UIDevice.current
        List {
            Section("Device (UIDevice)") {
                LabeledContent("Model", value: device.model)
                LabeledContent("System", value: "\(device.systemName) \(device.systemVersion)")
                LabeledContent("Idiom", value: idiomName(device.userInterfaceIdiom))
            }
            Section("Screen (UIScreen)") {
                if let screen {
                    LabeledContent("Size in points", value: sizeText(screen.bounds.size))
                    LabeledContent("Size in pixels", value: sizeText(screen.nativeBounds.size))
                    LabeledContent("Scale", value: "\(screen.scale)")
                }
            }
            Section("Traits (SwiftUI environment)") {
                LabeledContent("Horizontal size class", value: name(horizontalSizeClass))
                LabeledContent("Vertical size class", value: name(verticalSizeClass))
                LabeledContent("displayScale", value: "\(displayScale)")
                LabeledContent("dynamicTypeSize", value: "\(dynamicTypeSize)")
            }
        }
        .onAppear {
            print("device:", device.model, device.systemVersion)
            print("size classes: h =", name(horizontalSizeClass), " v =", name(verticalSizeClass))
        }
    }

    private func sizeText(_ size: CGSize) -> String {
        "\(Int(size.width)) x \(Int(size.height))"
    }

    private func name(_ sizeClass: UserInterfaceSizeClass?) -> String {
        switch sizeClass {
        case .compact: "compact"
        case .regular: "regular"
        default: "unknown"
        }
    }

    private func idiomName(_ idiom: UIUserInterfaceIdiom) -> String {
        switch idiom {
        case .phone: "phone"
        case .pad: "pad"
        default: "other"
        }
    }
}

// An iPhone held upright is compact wide and regular tall. Most iPhones in
// landscape are compact both ways; the largest are regular wide. A full-screen
// iPad is regular both ways. Design for size classes, not for device models.

// TRY IT: run on another simulator, such as
// LESSON_DEVICE="iPad Pro 13-inch (M5)" ./run 5, and rotate it (Command-Left
// Arrow in the Simulator). Which values change?
