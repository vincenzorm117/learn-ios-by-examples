// 163: Picking photos
//
// PhotosPicker shows the system photo picker. It runs outside your app, so
// you need no permission and no Info.plist key: your app only ever sees the
// photos the user picks. What you get back is a PhotosPickerItem, a promise
// of the data, which you load with loadTransferable. The Simulator comes with
// a few sample photos to pick from.
//
// Run: ./run 163

import PhotosUI
import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var selection: [PhotosPickerItem] = []
    @State private var images: [UIImage] = []
    @State private var isLoading = false

    public var body: some View {
        NavigationStack {
            ScrollView {
                if images.isEmpty {
                    ContentUnavailableView(
                        "No photos yet",
                        systemImage: "photo.on.rectangle.angled",
                        description: Text("Tap Choose Photos. The app sees only the ones you pick.")
                    )
                    .padding(.top, 80)
                }
                // Show what was picked in a simple grid.
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 110), spacing: 4)], spacing: 4) {
                    ForEach(images.indices, id: \.self) { index in
                        Image(uiImage: images[index])
                            .resizable()
                            .scaledToFill()
                            .frame(minWidth: 0, maxWidth: .infinity)
                            .frame(height: 110)
                            .clipped()
                    }
                }
                .padding(4)
            }
            .navigationTitle("Photos Picker")
            .toolbar {
                if isLoading { ProgressView() }
            }
            .safeAreaInset(edge: .bottom) {
                // The picker is a view like a button: it shows the system
                // picker and writes the chosen items into the binding.
                PhotosPicker(
                    selection: $selection,
                    maxSelectionCount: 6,
                    matching: .images
                ) {
                    Label("Choose Photos", systemImage: "photo.badge.plus")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .padding()
            }
            // When the selection changes, load each item's data. Loading is
            // async because a photo may have to come from iCloud first.
            .task(id: selection) {
                isLoading = true
                var loaded: [UIImage] = []
                for item in selection {
                    if let data = try? await item.loadTransferable(type: Data.self),
                       let image = UIImage(data: data) {
                        loaded.append(image)
                    }
                }
                images = loaded
                isLoading = false
                print("picked \(selection.count), loaded \(loaded.count)")
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: change `matching: .images` to `.any(of: [.images, .screenshots])`
// and set maxSelectionCount to 1, with a single PhotosPickerItem? binding.
