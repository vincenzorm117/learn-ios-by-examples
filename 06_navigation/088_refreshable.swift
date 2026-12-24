// 088: Pull to refresh
//
// .refreshable adds pull to refresh: drag the list down and a spinner shows
// while your async closure runs. The spinner stays until the closure returns,
// so await the real work inside it. Here a short Task.sleep stands in for a
// network call; section 08 does the real thing.
//
// Run: ./run 88

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var headlines = ["Pull down to load newer headlines"]
    @State private var loads = 0

    public var body: some View {
        NavigationStack {
            List(headlines, id: \.self) { headline in
                Text(headline)
            }
            .navigationTitle("News")
            // The closure is async. It runs on the main actor, like the view.
            .refreshable {
                print("refreshing…")
                // Pretend to fetch for a second. try? ignores cancellation.
                try? await Task.sleep(for: .seconds(1))
                loads += 1
                headlines.insert("Headline \(loads), loaded at \(Date.now.formatted(date: .omitted, time: .standard))", at: 0)
                print("done")
            }
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: refreshable works on a ScrollView too. Swap the List for a
// ScrollView with a VStack of Texts.
