// 183: Plurals and formatting
//
// "1 files" is wrong, and so is writing your own if count == 1. Automatic
// grammar agreement fixes it: mark a phrase with ^[...](inflect: true) and
// Foundation makes the noun agree with the number (in English, French,
// German, Italian, Portuguese and Spanish). Numbers, money, dates and
// measurements must also follow the user's locale: format them with a
// FormatStyle, never by hand. Text(value, format:) uses the locale in the
// environment, which the picker below overrides.
//
// Run: ./run 183

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var count = 1
    @State private var localeID = "en_US"
    private let price = 1234.5
    private let date = Date(timeIntervalSince1970: 1_798_000_000)
    private let distance = Measurement(value: 42.195, unit: UnitLength.kilometers)

    public var body: some View {
        let locale = Locale(identifier: localeID)
        Form {
            Section("Grammar agreement") {
                Stepper(value: $count, in: 0...12) {
                    // "0 files", "1 file", "2 files"... and "1 person", "2 people".
                    Text("^[\(count) file](inflect: true), ^[\(count) person](inflect: true)")
                }
            }
            Section("Locale") {
                Picker("Locale", selection: $localeID) {
                    Text("English (US)").tag("en_US")
                    Text("German").tag("de_DE")
                    Text("French").tag("fr_FR")
                    Text("Japanese").tag("ja_JP")
                    Text("Arabic (Egypt)").tag("ar_EG")
                }
            }
            Section("Formatted for that locale") {
                // These read the locale from the environment.
                Text(price, format: .number)
                Text(price, format: .currency(code: "EUR"))
                Text(0.256, format: .percent)
                Text(date, format: .dateTime.weekday(.wide).day().month(.wide).year())
                Text(date, format: .dateTime.hour().minute())
                Text(["apples", "pears", "plums"], format: .list(type: .and))
                Text(distance, format: .measurement(width: .wide))
            }
            .environment(\.locale, locale)
        }
        .onChange(of: localeID, initial: true) {
            // Outside a view, give the style its locale yourself.
            print(localeID, price.formatted(.currency(code: "EUR").locale(locale)))
        }
    }
}

// The same agreement works in code, with AttributedString:
//     String(AttributedString(localized: "^[\(n) file](inflect: true)").characters)
// For languages with more plural forms (Arabic has six, Polish four), a
// String Catalog (lesson 182) lets translators fill in each form.

// TRY IT: add Text(Duration.seconds(5000), format: .units()) and switch
// between the locales.
