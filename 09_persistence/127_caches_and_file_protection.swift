// 127: Caches, backups and file protection
//
// Where a file lives says how it is treated. Library/Caches is for things
// you can fetch or make again: it isn't backed up, and the system may empty
// it when space runs low. A file in Documents or Application Support that is
// big but replaceable can be marked isExcludedFromBackup. And any file can
// ask for data protection: with .complete, it can't be read while the device
// is locked.
//
// Run: ./run 127

import SwiftUI

struct FileFacts: Identifiable {
    let id = UUID()
    let name: String
    let folder: String
    let excludedFromBackup: Bool
    let protection: String
}

func facts(for url: URL, folder: String) -> FileFacts {
    // Resource values are facts about a file, read (and some set) by key.
    let values = try? url.resourceValues(forKeys: [.isExcludedFromBackupKey, .fileProtectionKey])
    let protection: String? = switch values?.fileProtection {
    case .complete?: "Complete"
    case .completeUnlessOpen?: "Unless open"
    case .completeUntilFirstUserAuthentication?: "Until first unlock"
    case URLFileProtection.none?: "None"
    default: nil
    }
    return FileFacts(name: url.lastPathComponent, folder: folder,
                     excludedFromBackup: values?.isExcludedFromBackup ?? false,
                     protection: protection ?? "unknown")
}

func makeFiles() throws -> [FileFacts] {
    let data = Data("some bytes".utf8)

    // 1. A cache file: re-creatable, so it goes in Caches.
    let cache = URL.cachesDirectory.appending(path: "lesson127-thumbnail.dat")
    try data.write(to: cache)

    // 2. A big download in Application Support, kept out of backups.
    let support = URL.applicationSupportDirectory
    try FileManager.default.createDirectory(at: support, withIntermediateDirectories: true)
    var download = support.appending(path: "lesson127-map-tiles.dat")
    try data.write(to: download)
    var values = URLResourceValues()
    values.isExcludedFromBackup = true
    try download.setResourceValues(values) // needs a var URL

    // 3. Something private in Documents, locked away with the device.
    let secret = URL.documentsDirectory.appending(path: "lesson127-diary.txt")
    try data.write(to: secret, options: [.atomic, .completeFileProtection])

    return [facts(for: cache, folder: "Caches"),
            facts(for: download, folder: "Application Support"),
            facts(for: secret, folder: "Documents")]
}

public struct Lesson: View {
    public init() {}

    @State private var files: [FileFacts] = []
    @State private var error: String?

    public var body: some View {
        NavigationStack {
            List {
                ForEach(files) { file in
                    Section(file.folder) {
                        LabeledContent("File", value: file.name)
                        LabeledContent("Excluded from backup", value: file.excludedFromBackup ? "yes" : "no")
                        LabeledContent("Protection", value: file.protection)
                    }
                }
                if let error { Text(error).foregroundStyle(.red) }
                Section {
                    Text("""
                        Caches is never backed up, whatever the flag says. The \
                        Simulator has no passcode and doesn't enforce data \
                        protection: it reports the default for every file. On \
                        a device the diary shows Complete.
                        """)
                    .font(.footnote)
                }
            }
            .navigationTitle("Where files go")
        }
        .onAppear {
            do {
                files = try makeFiles()
                for file in files { print(file.folder, file.excludedFromBackup, file.protection) }
            } catch {
                self.error = error.localizedDescription
            }
        }
    }
}

// The default protection for new files is
// .completeUntilFirstUserAuthentication: readable once the user has unlocked
// the device after starting it. Background work, such as a download that
// finishes while the phone is locked, can't open .complete files.

#Preview {
    Lesson()
}

// TRY IT: add a "Clear cache" button that deletes everything in
// URL.cachesDirectory whose name starts with "lesson127".
