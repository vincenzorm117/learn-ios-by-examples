// 117: UserDefaults: small settings that last
//
// UserDefaults is a small key-value store, saved in the app's container and
// kept between launches. It is for settings and little facts ("has seen the
// welcome screen", "preferred units"), not for documents or big data, and
// not for secrets (that is the Keychain, lesson 126). @AppStorage (lesson
// 053) is a SwiftUI wrapper around it. Run the lesson twice: the count grows.
//
// Run: ./run 117

import SwiftUI

// Keys are plain strings, so keep them in one place to avoid typos.
enum Keys {
    static let launches = "lesson117.launches"
    static let units = "lesson117.units"
    static let lastOpened = "lesson117.lastOpened"
}

public struct Lesson: View {
    public init() {}

    @State private var launches = 0
    @State private var units = "metric"
    @State private var lastOpened: Date?

    public var body: some View {
        Form {
            Section("Read on appear") {
                LabeledContent("Times opened", value: "\(launches)")
                LabeledContent("Last opened", value: lastOpened?.formatted() ?? "never")
            }
            Section("A setting") {
                Picker("Units", selection: $units) {
                    Text("Metric").tag("metric")
                    Text("Imperial").tag("imperial")
                }
                // Write as soon as it changes. UserDefaults saves to disk by
                // itself; there is no save() to call.
                .onChange(of: units) {
                    UserDefaults.standard.set(units, forKey: Keys.units)
                    print("saved units = \(units)")
                }
            }
            Section {
                Button("Forget everything", role: .destructive) {
                    for key in [Keys.launches, Keys.units, Keys.lastOpened] {
                        UserDefaults.standard.removeObject(forKey: key)
                    }
                    load()
                }
            }
        }
        .onAppear {
            let defaults = UserDefaults.standard
            // register(defaults:) supplies values for keys never written. It
            // is not saved, so call it at every launch.
            defaults.register(defaults: [Keys.units: "metric"])

            // integer(forKey:) returns 0 for a missing key.
            defaults.set(defaults.integer(forKey: Keys.launches) + 1, forKey: Keys.launches)
            load()
            // Date is one of the types UserDefaults stores directly, along
            // with String, numbers, Bool, Data, URL, and arrays and
            // dictionaries of these.
            defaults.set(Date.now, forKey: Keys.lastOpened)
            print("launches: \(launches), units: \(units)")
        }
    }

    func load() {
        let defaults = UserDefaults.standard
        launches = defaults.integer(forKey: Keys.launches)
        units = defaults.string(forKey: Keys.units) ?? "metric"
        // object(forKey:) returns Any?, so cast it to the type you stored.
        lastOpened = defaults.object(forKey: Keys.lastOpened) as? Date
    }
}

// The values live in Library/Preferences/<bundle id>.plist inside the app's
// container. Deleting the app deletes them.

#Preview {
    Lesson()
}

// TRY IT: store an array of recent search terms with set(_:forKey:) and
// read it back with stringArray(forKey:).
