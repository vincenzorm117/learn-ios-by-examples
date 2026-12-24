// 033: Lazy stacks
//
// LazyVStack and LazyHStack build their rows only when they are about to come
// on screen, so a list of thousands of rows appears at once. Use them inside a
// ScrollView. They can also pin section headers to the top while their
// section scrolls past. Scroll and watch the terminal: rows are made as they
// appear.
//
// Run: ./run 33

import SwiftUI

public struct Lesson: View {
    public init() {}

    private let letters = ["A", "B", "C", "D", "E"]

    public var body: some View {
        ScrollView {
            // pinnedViews keeps each section's header at the top as you scroll.
            LazyVStack(spacing: 8, pinnedViews: .sectionHeaders) {
                ForEach(letters, id: \.self) { letter in
                    Section {
                        ForEach(1...200, id: \.self) { n in
                            LazyRow(title: "\(letter)\(n)")
                        }
                    } header: {
                        Text("Section \(letter)")
                            .font(.headline)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                            .background(.bar)
                    }
                }
            }
            .padding(.horizontal)
        }
    }
}

struct LazyRow: View {
    let title: String

    var body: some View {
        // Only the rows near the screen are built: about 15, not 1000.
        let _ = print("building", title)
        Text(title)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(.background.secondary, in: .rect(cornerRadius: 10))
    }
}

// Lazy stacks size themselves from the rows built so far, so the scroll bar
// can jump as you go. List (lesson 084) is lazy too, and in UIKit
// UITableView and UICollectionView reuse cells for the same reason.

// TRY IT: change LazyVStack to VStack (removing pinnedViews) and count the
// lines printed at launch.
