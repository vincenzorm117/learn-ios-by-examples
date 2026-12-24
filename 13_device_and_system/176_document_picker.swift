// 176: Picking documents
//
// fileImporter shows the Files browser and gives you the URLs the user
// picked, filtered by type (UTType). Those files are outside your app's
// sandbox, so wrap the reading in start/stopAccessingSecurityScopedResource.
// fileExporter is the opposite: the user chooses where to save. The
// Simulator's Files app starts empty, so save a sample file first, then
// open it.
//
// Run: ./run 176

import SwiftUI
import UniformTypeIdentifiers

public struct Lesson: View {
    public init() {}

    @State private var importing = false
    @State private var exporting = false
    @State private var fileName = ""
    @State private var details = ""
    @State private var preview = ""

    public var body: some View {
        Form {
            Section {
                Button("1. Save a Sample File...", systemImage: "square.and.arrow.down") { exporting = true }
                Button("2. Open a File...", systemImage: "folder") { importing = true }
            } footer: {
                Text("Save to On My iPhone, then open the file you saved.")
            }
            Section("Picked file") {
                if fileName.isEmpty {
                    Text("None yet").foregroundStyle(.secondary)
                } else {
                    LabeledContent("Name", value: fileName)
                    LabeledContent("Details", value: details)
                    Text(preview).font(.callout.monospaced())
                }
            }
        }
        // Offer only plain text and PDFs. UTType.item would allow anything.
        .fileImporter(isPresented: $importing, allowedContentTypes: [.plainText, .pdf]) { result in
            switch result {
            case .success(let url): read(url)
            case .failure(let error): print("import failed: \(error)")
            }
        }
        // A String is Transferable, so it can be exported as a text file.
        .fileExporter(
            isPresented: $exporting,
            item: "Hello from lesson 176.\nThis file was saved with fileExporter.\n",
            contentTypes: [.plainText],
            defaultFilename: "lesson176.txt"
        ) { result in
            print("export: \(result)")
        }
    }

    func read(_ url: URL) {
        // Ask for access; give it back when done, even if reading fails.
        guard url.startAccessingSecurityScopedResource() else {
            print("no access to \(url)")
            return
        }
        defer { url.stopAccessingSecurityScopedResource() }

        fileName = url.lastPathComponent
        let values = try? url.resourceValues(forKeys: [.fileSizeKey, .contentTypeKey])
        let size = (values?.fileSize ?? 0).formatted(.byteCount(style: .file))
        details = "\(values?.contentType?.localizedDescription ?? "?"), \(size)"
        if values?.contentType?.conforms(to: .text) == true {
            preview = (try? String(contentsOf: url, encoding: .utf8)) ?? ""
        } else {
            preview = "(not text)"
        }
        print("read \(fileName): \(details)")
    }
}

// TRY IT: add allowsMultipleSelection: true, which makes the result a list
// of URLs.
