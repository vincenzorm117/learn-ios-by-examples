// 196: Program: photo journal
//
// A journal of photos with captions. Pick a photo with PhotosPicker (lesson
// 163), write a caption, and the entry is saved: the picture as a JPEG file
// and the list of entries as JSON, both in a folder inside the app's
// Documents (lessons 118 and 119). Entries show in a grid, newest first;
// open one to read it, share it, or delete it, which removes its file too.
// The first launch adds one entry with a drawn picture, so the grid isn't
// empty.
//
// Run: ./run 196

import PhotosUI
import SwiftUI

struct Entry: Codable, Identifiable, Hashable {
    var id = UUID()
    var caption: String
    var date: Date
    var imageFile: String // a file name inside the journal folder
}

// Owns the files. Everything goes through here.
@MainActor @Observable
final class Journal {
    private(set) var entries: [Entry] = []
    let folder = URL.documentsDirectory.appending(path: "PhotoJournal")
    private var indexFile: URL { folder.appending(path: "entries.json") }

    init() {
        try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        if let data = try? Data(contentsOf: indexFile),
           let saved = try? JSONDecoder().decode([Entry].self, from: data) {
            entries = saved
        }
        if entries.isEmpty, !FileManager.default.fileExists(atPath: indexFile.path) {
            addWelcomeEntry()
        }
        print("journal at \(folder.path): \(entries.count) entries")
    }

    func image(for entry: Entry) -> UIImage? {
        UIImage(contentsOfFile: folder.appending(path: entry.imageFile).path)
    }

    func add(_ image: UIImage, caption: String) throws {
        let name = UUID().uuidString + ".jpg"
        guard let data = image.jpegData(compressionQuality: 0.8) else { return }
        // .atomic writes to a temporary file first, so a crash can't leave
        // half a picture behind.
        try data.write(to: folder.appending(path: name), options: .atomic)
        entries.insert(Entry(caption: caption, date: .now, imageFile: name), at: 0)
        try save()
    }

    func delete(_ entry: Entry) {
        try? FileManager.default.removeItem(at: folder.appending(path: entry.imageFile))
        entries.removeAll { $0.id == entry.id }
        try? save()
    }

    private func save() throws {
        let encoder = JSONEncoder()
        encoder.outputFormatting = .prettyPrinted
        try encoder.encode(entries).write(to: indexFile, options: .atomic)
    }

    private func addWelcomeEntry() {
        let picture = ZStack {
            LinearGradient(colors: [.orange, .pink, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
            Image(systemName: "camera.macro").font(.system(size: 120)).foregroundStyle(.white)
        }
        .frame(width: 600, height: 600)
        let renderer = ImageRenderer(content: picture)
        if let image = renderer.uiImage {
            try? add(image, caption: "My first entry. Tap + to add a photo of your own.")
        }
    }
}

public struct Lesson: View {
    public init() {}

    @State private var journal = Journal()
    @State private var adding = false

    public var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 160), spacing: 12)], spacing: 12) {
                    ForEach(journal.entries) { entry in
                        NavigationLink(value: entry) {
                            EntryCard(entry: entry, image: journal.image(for: entry))
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
            .overlay {
                if journal.entries.isEmpty {
                    ContentUnavailableView("No Entries", systemImage: "photo.on.rectangle", description: Text("Tap + to add a photo."))
                }
            }
            .navigationTitle("Photo Journal")
            .navigationDestination(for: Entry.self) { entry in
                EntryDetail(entry: entry, journal: journal)
            }
            .toolbar {
                Button("New Entry", systemImage: "plus") { adding = true }
            }
            .sheet(isPresented: $adding) {
                NewEntryView(journal: journal)
            }
        }
    }
}

struct EntryCard: View {
    let entry: Entry
    let image: UIImage?

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Color.clear
                .aspectRatio(1, contentMode: .fit)
                .overlay {
                    if let image {
                        Image(uiImage: image).resizable().scaledToFill()
                    } else {
                        Image(systemName: "photo").foregroundStyle(.secondary)
                    }
                }
                .clipShape(.rect(cornerRadius: 12))
            Text(entry.caption).font(.subheadline).lineLimit(2)
            Text(entry.date, format: .dateTime.day().month().year())
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

struct EntryDetail: View {
    let entry: Entry
    let journal: Journal
    @Environment(\.dismiss) private var dismiss
    @State private var confirmDelete = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                if let image = journal.image(for: entry) {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .clipShape(.rect(cornerRadius: 16))
                }
                Text(entry.date, format: .dateTime.weekday(.wide).day().month(.wide).year().hour().minute())
                    .foregroundStyle(.secondary)
                Text(entry.caption).font(.title3)
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            if let image = journal.image(for: entry) {
                let picture = Image(uiImage: image)
                ShareLink(item: picture, preview: SharePreview(entry.caption, image: picture))
            }
            Button("Delete", systemImage: "trash", role: .destructive) { confirmDelete = true }
        }
        .confirmationDialog("Delete this entry?", isPresented: $confirmDelete, titleVisibility: .visible) {
            Button("Delete", role: .destructive) {
                journal.delete(entry)
                dismiss()
            }
        }
    }
}

struct NewEntryView: View {
    let journal: Journal
    @Environment(\.dismiss) private var dismiss
    @State private var item: PhotosPickerItem?
    @State private var image: UIImage?
    @State private var caption = ""
    @State private var errorMessage: String?

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    if let image {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .frame(maxHeight: 260)
                            .frame(maxWidth: .infinity)
                    }
                    // The label closure is Sendable, so it can't read the
                    // view's state: work out its text first.
                    let title = image == nil ? "Choose a Photo" : "Choose Another"
                    PhotosPicker(selection: $item, matching: .images) {
                        Label(title, systemImage: "photo.badge.plus")
                    }
                }
                Section("Caption") {
                    TextField("What happened?", text: $caption, axis: .vertical)
                        .lineLimit(2...5)
                }
                if let errorMessage {
                    Text(errorMessage).foregroundStyle(.red)
                }
            }
            .navigationTitle("New Entry")
            .navigationBarTitleDisplayMode(.inline)
            .task(id: item) {
                guard let item else { return }
                if let data = try? await item.loadTransferable(type: Data.self) {
                    image = UIImage(data: data)
                }
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        guard let image else { return }
                        do {
                            try journal.add(image, caption: caption)
                            print("saved an entry: \(caption)")
                            dismiss()
                        } catch {
                            errorMessage = "Could not save: \(error.localizedDescription)"
                        }
                    }
                    .disabled(image == nil)
                }
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: let the user edit a caption in EntryDetail, with a method
// journal.update(_:caption:) that saves the JSON again.
