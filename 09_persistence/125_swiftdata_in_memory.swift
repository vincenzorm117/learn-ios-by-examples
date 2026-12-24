// 125: In-memory containers for previews and tests
//
// A ModelConfiguration with isStoredInMemoryOnly: true keeps the database in
// memory: nothing touches the disk, and each container starts empty. That is
// just right for previews and tests, which want the same sample data every
// time and must never change real user data. This lesson starts fresh at
// every launch; compare lesson 121, which remembers.
//
// Run: ./run 125

import SwiftData
import SwiftUI

@Model
final class Score {
    var player: String
    var points: Int

    init(player: String, points: Int) {
        self.player = player
        self.points = points
    }
}

// A helper that makes a filled in-memory container. Previews, tests and this
// lesson all call it. @MainActor, because it uses the main context.
@MainActor
func makeSampleContainer() -> ModelContainer {
    let configuration = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Score.self, configurations: configuration)
    for (player, points) in [("Ada", 42), ("Grace", 37), ("Linus", 28)] {
        container.mainContext.insert(Score(player: player, points: points))
    }
    return container
}

public struct Lesson: View {
    public init() {}

    // @State keeps the one container alive for as long as the view.
    @State private var container = makeSampleContainer()

    public var body: some View {
        Scoreboard().modelContainer(container)
    }
}

struct Scoreboard: View {
    @Query(sort: \Score.points, order: .reverse) private var scores: [Score]
    @Environment(\.modelContext) private var context

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(scores) { score in
                        LabeledContent(score.player, value: "\(score.points)")
                    }
                } footer: {
                    Text("Add players, then run the lesson again: you are back to three.")
                }
            }
            .navigationTitle("Scores")
            .toolbar {
                Button("Add", systemImage: "plus") {
                    context.insert(Score(player: "Player \(scores.count + 1)", points: .random(in: 0...50)))
                }
            }
        }
        .onAppear {
            let inMemory = context.container.configurations.first?.isStoredInMemoryOnly ?? false
            print("in memory: \(inMemory), scores: \(scores.count)")
        }
    }
}

// In a preview, the same helper gives sample data with no store on disk.
#Preview {
    Scoreboard().modelContainer(makeSampleContainer())
}

// A test (Swift Testing) can do the same:
//
//     @Test @MainActor func addingAScore() throws {
//         let context = makeSampleContainer().mainContext
//         context.insert(Score(player: "New", points: 1))
//         #expect(try context.fetchCount(FetchDescriptor<Score>()) == 4)
//     }

// TRY IT: add a second in-memory container in a preview with no scores at
// all, to see what the empty list looks like.
