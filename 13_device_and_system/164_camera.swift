// 164: The camera
//
// SwiftUI has no camera view, so this wraps UIKit's UIImagePickerController
// in a representable with a coordinator as its delegate (lessons 158 and
// 159). Not every device has a camera, and a Simulator may not (recent ones
// can borrow your Mac's), so always ask isSourceTypeAvailable first and fall
// back to the photo library. The first time, the user is asked for
// permission, with the app's NSCameraUsageDescription text.
//
// Run: ./run 164

import SwiftUI
import UIKit

struct ImagePicker: UIViewControllerRepresentable {
    let source: UIImagePickerController.SourceType
    let onPick: (UIImage?) -> Void

    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = source
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ picker: UIImagePickerController, context: Context) {}

    func makeCoordinator() -> Coordinator { Coordinator(onPick: onPick) }

    // The picker's delegate must also be a UINavigationControllerDelegate,
    // because UIImagePickerController is a navigation controller.
    final class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        let onPick: (UIImage?) -> Void
        init(onPick: @escaping (UIImage?) -> Void) { self.onPick = onPick }

        func imagePickerController(
            _ picker: UIImagePickerController,
            didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]
        ) {
            onPick(info[.originalImage] as? UIImage)
        }

        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            onPick(nil)
        }
    }
}

public struct Lesson: View {
    public init() {}

    // Asked once: true on every iPhone, and false where there's no camera.
    private let hasCamera = UIImagePickerController.isSourceTypeAvailable(.camera)
    @State private var source: UIImagePickerController.SourceType?
    @State private var photo: UIImage?

    public var body: some View {
        VStack(spacing: 20) {
            Group {
                if let photo {
                    Image(uiImage: photo).resizable().scaledToFit()
                } else {
                    Image(systemName: "camera").font(.system(size: 60)).foregroundStyle(.secondary)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: 360)
            .background(.quaternary, in: .rect(cornerRadius: 16))

            if hasCamera {
                Button("Take a Photo", systemImage: "camera") { source = .camera }
                    .buttonStyle(.borderedProminent)
            } else {
                Text("This device has no camera, so the button below uses the photo library instead.")
                    .font(.callout)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            Button("Choose from Library", systemImage: "photo") { source = .photoLibrary }
                .buttonStyle(.bordered)
        }
        .padding()
        .onAppear { print("camera available: \(hasCamera)") }
        // Present the picker full screen, the way the camera expects to be.
        .fullScreenCover(item: $source) { source in
            ImagePicker(source: source) { image in
                if let image { photo = image }
                self.source = nil
            }
            .ignoresSafeArea()
        }
    }
}

// fullScreenCover(item:) needs an Identifiable value; the source type's raw
// value will do as its identity.
extension UIImagePickerController.SourceType: @retroactive Identifiable {
    public var id: Int { rawValue }
}

// TRY IT: set picker.allowsEditing = true, and read info[.editedImage]
// instead, to let the user crop the photo first.
