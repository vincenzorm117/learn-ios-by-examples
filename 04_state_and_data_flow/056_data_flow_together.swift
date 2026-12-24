// 056: Data flow: putting it together
//
// A small to-do list that uses most of this section: an @Observable store in
// the environment, @State for a draft that only one view cares about,
// @Binding and @FocusState for the input bar, @Bindable for rows, @AppStorage
// for a setting that lasts, `.task` to load the first items, and onChange to
// log. Each piece of data has exactly one owner.
//
// Run: ./run 56

import SwiftUI

@Observable
final class TodoItem: Identifiable {
    let id = UUID()
    var title: String
    var isDone: Bool

    init(_ title: String, isDone: Bool = false) {
        self.title = title
        self.isDone = isDone
    }
}

// @MainActor: the store lives with the views on the main actor, so its async
// load() runs there too and can set properties safely. Without it, Swift 6
// refuses to send the store off to a nonisolated async method.
@MainActor
@Observable
final class TodoStore {
    var items: [TodoItem] = []
    var isLoading = true

    var remaining: Int { items.filter { !$0.isDone }.count }

    func add(_ title: String) {
        items.append(TodoItem(title))
    }

    func clearDone() {
        items.removeAll(where: \.isDone)
    }

    // Pretends to load saved items, as a real app might from disk.
    func load() async {
        try? await Task.sleep(for: .seconds(1))
        items = [TodoItem("Buy milk"), TodoItem("Call Sam", isDone: true), TodoItem("Water plants")]
        isLoading = false
    }
}

// Edits a draft it doesn't own, and reports when the user submits.
struct AddBar: View {
    @Binding var draft: String
    let onAdd: () -> Void
    @FocusState private var isFocused: Bool

    var body: some View {
        HStack {
            TextField("New item", text: $draft)
                .textFieldStyle(.roundedBorder)
                .focused($isFocused)
                .onSubmit(add) // the Return key
            Button("Add", systemImage: "plus.circle.fill", action: add)
                .labelStyle(.iconOnly)
                .font(.title2)
                .disabled(draft.trimmingCharacters(in: .whitespaces).isEmpty)
        }
    }

    private func add() {
        onAdd()
        isFocused = true // keep the keyboard up for the next one
    }
}

struct TodoRow: View {
    @Bindable var item: TodoItem

    var body: some View {
        Toggle(isOn: $item.isDone) {
            Text(item.title)
                .strikethrough(item.isDone)
                .foregroundStyle(item.isDone ? .secondary : .primary)
        }
    }
}

// Reads the store from the environment; owns only the draft.
struct TodoScreen: View {
    @Environment(TodoStore.self) private var store
    @State private var draft = ""
    @AppStorage("lesson056.hideDone") private var hideDone = false

    var body: some View {
        VStack(alignment: .leading) {
            Group {
                Text("To do").font(.largeTitle.bold())
                Text("\(store.remaining) left").foregroundStyle(.secondary)

                AddBar(draft: $draft) {
                    let title = draft.trimmingCharacters(in: .whitespaces)
                    guard !title.isEmpty else { return }
                    store.add(title)
                    draft = ""
                }
            }
            .padding(.horizontal) // the List has insets of its own

            if store.isLoading {
                ProgressView("Loading...")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                List(store.items.filter { !hideDone || !$0.isDone }) { item in
                    TodoRow(item: item)
                }
                .listStyle(.plain)
            }

            HStack {
                Toggle("Hide done", isOn: $hideDone)
                    .fixedSize()
                Spacer()
                Button("Clear done", role: .destructive) { store.clearDone() }
            }
            .padding(.horizontal)
        }
        .padding(.vertical)
        .onChange(of: store.remaining) { oldValue, newValue in
            print("remaining: \(oldValue) -> \(newValue)")
        }
    }
}

public struct Lesson: View {
    // The one owner of the list.
    @State private var store = TodoStore()

    public init() {}

    public var body: some View {
        TodoScreen()
            .environment(store)
            .task {
                await store.load()
                print("loaded \(store.items.count) items")
            }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a Picker (in TodoScreen) to sort by title or keep the order
// added, and keep the choice with @AppStorage.
