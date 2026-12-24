// 182: Localization
//
// A string literal passed to Text is a LocalizedStringKey: SwiftUI looks it
// up in the app's translations and falls back to the literal itself. In
// other code, String(localized:) does the lookup, and LocalizedStringResource
// keeps the key to look up later (App Intents and widgets take these). The
// translations live in a String Catalog (Localizable.xcstrings) that Xcode
// fills in as you build. This lesson module has no catalog, so every string
// shows in English; the comments at the end show how an app adds one.
//
// Run: ./run 182

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var name = "Sam"

    // A resource: the key, a default value and a comment for translators.
    // Nothing is looked up until it's shown or turned into a String.
    let greeting = LocalizedStringResource("Good morning", comment: "A greeting at the top of the home screen")

    public var body: some View {
        // Interpolations become placeholders: the key is "Welcome back, %@!".
        let welcome = String(localized: "Welcome back, \(name)!", comment: "Shown after signing in")
        Form {
            Section("Looked up") {
                Text("Hello, world!")       // a literal: localized
                Text(greeting)              // a resource: localized
                Text(welcome)               // already a String: shown as is
                TextField("Name", text: $name)
            }
            Section("Not looked up") {
                // A String variable, or verbatim:, is never looked up. Use it
                // for user data, like names, and for codes and numbers.
                Text(verbatim: "Hello, world!")
                Text(name)
            }
            Section("This device") {
                LabeledContent("Locale", value: Locale.current.identifier)
                LabeledContent("Languages", value: Locale.preferredLanguages.prefix(3).joined(separator: ", "))
                LabeledContent("App has", value: Bundle.main.localizations.joined(separator: ", "))
            }
        }
        .onAppear {
            print("welcome: \(welcome)")
            print("greeting: \(String(localized: greeting))")
        }
    }
}

// A LocalizedStringKey is not a String, so it can't be used as one:
// let title: String = LocalizedStringKey("Title") // ERROR: cannot convert value of type 'LocalizedStringKey' to specified type 'String'

// How a real app adds translations:
// 1. File > New > File > String Catalog, named Localizable.xcstrings.
// 2. Add languages in the catalog (or the project's Info tab), say French.
// 3. Build. Xcode finds every Text literal, String(localized:) and
//    LocalizedStringResource, and adds their keys to the catalog.
// 4. Type the translations into the catalog's table. The file is JSON:
//
//    "Welcome back, %@!" : {
//      "comment" : "Shown after signing in",
//      "localizations" : {
//        "fr" : { "stringUnit" : { "state" : "translated", "value" : "Bon retour, %@ !" } }
//      }
//    }
//
// To try a language without changing the Simulator's settings, edit the
// scheme: Run > Options > App Language, or pass `-AppleLanguages (fr)`.
// In a Swift package, a target with a catalog needs defaultLocalization in
// Package.swift, and its code passes `bundle: .module` to find its strings.

// TRY IT: make a LocalizedStringResource for "Goodbye" and show it in a Text.
