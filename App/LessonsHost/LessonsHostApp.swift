// The host app: the one real iOS app in this course. It lists every lesson
// and shows the one you pick. `./run 29` launches it straight into lesson 29,
// by passing the launch argument `-lesson 29` (launch arguments of the form
// -name value can be read from UserDefaults).
//
// Lesson 002 walks through this file.

import Catalog
import SwiftUI

@main
struct LessonsHostApp: App {
    init() {
        // Send each printed line out at once, even when the output goes to a
        // file rather than a terminal, so ./run can show it.
        setvbuf(stdout, nil, _IOLBF, 0)
    }

    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}

struct RootView: View {
    // Set by `-lesson N` on launch; 0 means "show the list".
    @AppStorage("lesson") private var startLesson = 0
    @State private var openLesson: LessonEntry?

    var body: some View {
        if let entry = Catalog.lessons.first(where: { $0.number == startLesson }) {
            // Launched for one lesson: show only that lesson, as the whole app.
            entry.screen()
        } else {
            LessonList(openLesson: $openLesson)
                .fullScreenCover(item: $openLesson) { entry in
                    entry.screen()
                        .overlay(alignment: .bottomTrailing) {
                            Button("Lessons", systemImage: "list.bullet") {
                                openLesson = nil
                            }
                            .buttonStyle(.glass)
                            .padding()
                        }
                }
        }
    }
}

struct LessonList: View {
    @Binding var openLesson: LessonEntry?

    private var sections: [(title: String, lessons: [LessonEntry])] {
        var result: [(title: String, lessons: [LessonEntry])] = []
        for entry in Catalog.lessons {
            if result.last?.title == entry.section {
                result[result.count - 1].lessons.append(entry)
            } else {
                result.append((entry.section, [entry]))
            }
        }
        return result
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach(sections, id: \.title) { section in
                    Section(section.title) {
                        ForEach(section.lessons) { entry in
                            Button {
                                openLesson = entry
                            } label: {
                                HStack(alignment: .firstTextBaseline) {
                                    Text(String(format: "%03d", entry.number))
                                        .monospacedDigit()
                                        .foregroundStyle(.secondary)
                                    Text(entry.title)
                                        .foregroundStyle(.primary)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Lessons")
        }
    }
}
