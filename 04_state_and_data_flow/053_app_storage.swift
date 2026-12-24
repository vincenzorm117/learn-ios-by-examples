// 053: @AppStorage: state that survives a relaunch
//
// `@AppStorage("key")` works like @State, but keeps the value in UserDefaults,
// a small store of settings inside the app's own container. Quit the app and
// the value is still there next time. Use it for small preferences (strings,
// numbers, Bools, dates, URLs, enums with raw values), not for documents.
// The host app reads `-lesson 53` with @AppStorage("lesson") too.
//
// Run: ./run 53

import SwiftUI

enum Units: String, CaseIterable {
    case metric, imperial
}

public struct Lesson: View {
    // The default is used until something is stored under the key.
    @AppStorage("lesson053.launches") private var launches = 0
    @AppStorage("lesson053.nickname") private var nickname = ""
    @AppStorage("lesson053.units") private var units = Units.metric
    // Arrays and your own structs aren't supported. Encode them to Data or a
    // String, or keep them in a file (section 09).
    // @AppStorage("lesson053.tags") private var tags: [String] = [] // ERROR: no exact matches in call to initializer

    public init() {}

    public var body: some View {
        Form {
            Section("Kept between launches") {
                LabeledContent("Times opened", value: "\(launches)")
                TextField("Nickname", text: $nickname)
                Picker("Units", selection: $units) {
                    ForEach(Units.allCases, id: \.self) { Text($0.rawValue) }
                }
            }
            Section {
                Button("Forget everything", role: .destructive) {
                    // Removing the keys brings back the defaults.
                    for key in ["launches", "nickname", "units"] {
                        UserDefaults.standard.removeObject(forKey: "lesson053.\(key)")
                    }
                }
            } footer: {
                Text("Run the lesson again: the count goes up, and the nickname stays.")
            }
        }
        .onAppear {
            launches += 1
            // @AppStorage is UserDefaults underneath, so this sees the same value.
            print("launches stored: \(UserDefaults.standard.integer(forKey: "lesson053.launches"))")
            print("nickname stored: \"\(nickname)\", units: \(units.rawValue)")
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add an @AppStorage Bool for "Show tips" with a Toggle, and quit and
// reopen the lesson to see it kept.
