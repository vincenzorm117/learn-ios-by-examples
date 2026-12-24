// 181: Grouping for VoiceOver
//
// By default, VoiceOver stops on every piece of text and every image. For a
// card made of five small views, that's five swipes to hear one thing.
// accessibilityElement(children:) groups them: .combine joins the children's
// labels into one element, .ignore hides them so you write the label
// yourself, and .contain keeps them separate but inside a named group. Fewer,
// better elements make an app faster to use by ear.
//
// Run: ./run 181

import SwiftUI

struct FlightCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text("LHR").font(.title.bold())
                Image(systemName: "airplane")
                Text("JFK").font(.title.bold())
            }
            Text("Departs 09:40, gate B32")
            Text("On time").foregroundStyle(.green)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.quaternary, in: .rect(cornerRadius: 12))
    }
}

public struct Lesson: View {
    public init() {}

    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text("No grouping: 5 stops").font(.headline)
                FlightCard()

                Text(".combine: 1 stop, labels joined").font(.headline)
                // VoiceOver: "LHR, Airplane, JFK, Departs 09:40, gate B32, On time"
                FlightCard()
                    .accessibilityElement(children: .combine)

                Text(".ignore: 1 stop, your own words").font(.headline)
                // Better: write it the way a person would say it.
                FlightCard()
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("London Heathrow to New York JFK")
                    .accessibilityValue("Departs 9:40 from gate B32, on time")

                Text(".contain: 5 stops, in a named group").font(.headline)
                FlightCard()
                    .accessibilityElement(children: .contain)
                    .accessibilityLabel("Return flight")
            }
            .padding()
        }
        .onAppear { print("4 cards: no grouping, combine, ignore, contain") }
    }
}

// accessibilitySortPriority changes the order VoiceOver reads siblings in:
// a higher priority is read first.

// TRY IT: in Accessibility Inspector, step through the cards with the arrow
// buttons and count the stops for each.
