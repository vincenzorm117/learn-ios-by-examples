// 177: Accessibility labels, values and hints
//
// VoiceOver reads each element aloud: its label (what it is), then its value
// (its current state), then, after a pause, its hint (what tapping does).
// SwiftUI guesses the label from text, so a Text or a Button with a title
// needs nothing. An icon-only button does: without a label, VoiceOver reads
// the symbol's name. Check your screens with Xcode's Accessibility Inspector
// (Xcode > Open Developer Tool), which works with the Simulator.
//
// Run: ./run 177

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var rating = 3
    @State private var isFavorite = false

    public var body: some View {
        Form {
            Section("An icon-only button") {
                Button {
                    isFavorite.toggle()
                } label: {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .font(.title)
                        .foregroundStyle(.pink)
                }
                // Label: what it is. Value: its state. Hint: what it does.
                .accessibilityLabel("Favorite")
                .accessibilityValue(isFavorite ? "On" : "Off")
                .accessibilityHint("Adds this recipe to your favorites")
            }

            Section("Stars") {
                HStack {
                    ForEach(1...5, id: \.self) { star in
                        Image(systemName: star <= rating ? "star.fill" : "star")
                            .foregroundStyle(.yellow)
                            .onTapGesture { rating = star }
                    }
                }
                .font(.title2)
                // Read the five images as one element, with a useful value.
                .accessibilityElement()
                .accessibilityLabel("Rating")
                .accessibilityValue("\(rating) out of 5 stars")
            }

            Section("Decoration") {
                HStack {
                    // Decoration only: VoiceOver skips it. For an image in
                    // your asset catalog, Image(decorative: "name") does the same.
                    Image(systemName: "sparkles")
                        .accessibilityHidden(true)
                    Text("Today's special")
                }
            }

            Section("What VoiceOver says") {
                Text("Favorite, \(isFavorite ? "On" : "Off"), button. Adds this recipe to your favorites.")
                Text("Rating, \(rating) out of 5 stars.")
                Text("Today's special.")
            }
            .font(.callout)
            .foregroundStyle(.secondary)
        }
        .onAppear { print("rating \(rating), favorite \(isFavorite)") }
    }
}

// Labels should be short and not repeat the kind of element: VoiceOver adds
// "button" itself, so the label is "Favorite", not "Favorite button".

// TRY IT: turn on VoiceOver in Accessibility Inspector (or on a device with
// Settings > Accessibility) and listen to each element.
