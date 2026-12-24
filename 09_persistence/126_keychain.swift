// 126: The Keychain: storing a secret
//
// Passwords and access tokens don't belong in UserDefaults or plain files.
// The Keychain stores them encrypted, outside the app's files. Its API is
// old and C-like: you describe an item with a dictionary of kSec... keys and
// call SecItemAdd, SecItemCopyMatching, SecItemUpdate or SecItemDelete. Each
// returns an OSStatus: errSecSuccess (0) or an error code.
//
// Run: ./run 126

import Security
import SwiftUI

// A small wrapper, so the rest of the app never sees the dictionaries.
// A "generic password" item is found by its service and account.
struct TokenStore {
    let service = "dev.learn-ios-by-examples.lesson126"
    let account = "api-token"

    private var baseQuery: [String: Any] {
        [kSecClass as String: kSecClassGenericPassword,
         kSecAttrService as String: service,
         kSecAttrAccount as String: account]
    }

    func save(_ token: String) -> OSStatus {
        let data = Data(token.utf8)
        // Try to update an existing item first...
        var status = SecItemUpdate(baseQuery as CFDictionary,
                                   [kSecValueData as String: data] as CFDictionary)
        if status == errSecItemNotFound {
            // ...and add one if there is none.
            var query = baseQuery
            query[kSecValueData as String] = data
            // Readable only after the first unlock since the device started,
            // and never copied to another device.
            query[kSecAttrAccessible as String] = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
            status = SecItemAdd(query as CFDictionary, nil)
        }
        return status
    }

    func read() -> String? {
        var query = baseQuery
        query[kSecReturnData as String] = true // give me the data back
        query[kSecMatchLimit as String] = kSecMatchLimitOne
        var result: CFTypeRef? // filled in through the pointer
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        guard status == errSecSuccess, let data = result as? Data else { return nil }
        return String(decoding: data, as: UTF8.self)
    }

    func delete() -> OSStatus {
        SecItemDelete(baseQuery as CFDictionary)
    }
}

public struct Lesson: View {
    public init() {}

    @State private var input = "secret-\(Int.random(in: 1000...9999))"
    @State private var stored: String?
    @State private var log: [String] = []
    private let store = TokenStore()

    public var body: some View {
        Form {
            Section("Token") {
                TextField("Token", text: $input)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                Button("Save to Keychain") { note("save", store.save(input)) }
                Button("Read it back") {
                    stored = store.read()
                    log.append("read: \(stored ?? "nothing")")
                }
                Button("Delete", role: .destructive) { note("delete", store.delete()) }
            }
            Section("In the Keychain now") {
                Text(stored ?? "nothing").font(.body.monospaced())
            }
            Section("Log") {
                ForEach(log.indices, id: \.self) { Text(log[$0]).font(.caption.monospaced()) }
            }
        }
        .onAppear {
            stored = store.read()
            log.append("at launch: \(stored ?? "nothing stored")")
            print(log.last!)
        }
    }

    func note(_ action: String, _ status: OSStatus) {
        // SecCopyErrorMessageString turns a code into words.
        let message = SecCopyErrorMessageString(status, nil) as String? ?? "\(status)"
        log.append("\(action): \(message)")
        print(log.last!)
        stored = store.read()
    }
}

// Unlike UserDefaults, Keychain items can survive deleting the app, so don't
// count on a reinstall to clear them. Apps signed by the same team can share
// items through a keychain access group.

#Preview {
    Lesson()
}

// TRY IT: save a token, then run the lesson again. The value is read back at
// launch. Save a different token: does it add a second item or update?
