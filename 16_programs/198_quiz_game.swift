// 198: Program: quiz game
//
// A quiz with ten questions about Swift and iOS, a 15-second timer for each,
// and a score that rewards speed. The game is a state machine: an enum of
// phases (ready, asking, answered, finished) and one method per event, so
// the screen can never be in two states at once. The view just switches on
// the phase, with transitions and spring animations between them. The best
// score is kept with @AppStorage.
//
// Run: ./run 198

import SwiftUI

struct Question {
    let text: String
    let answers: [String]
    let correct: Int
}

let allQuestions = [
    Question(text: "Which property wrapper makes a view own a piece of state?", answers: ["@Binding", "@State", "@Environment", "@Bindable"], correct: 1),
    Question(text: "What does `let` declare?", answers: ["A constant", "A lazy value", "A function", "A loop"], correct: 0),
    Question(text: "Which view puts its children side by side?", answers: ["VStack", "ZStack", "HStack", "List"], correct: 2),
    Question(text: "What does `??` do?", answers: ["Force-unwraps", "Compares", "Gives a default for nil", "Throws"], correct: 2),
    Question(text: "Which framework stores @Model classes?", answers: ["Core Image", "SwiftData", "MapKit", "WidgetKit"], correct: 1),
    Question(text: "Where does a UIKit view controller set up its views?", answers: ["deinit", "viewDidLoad", "init(coder:)", "layoutSubviews only"], correct: 1),
    Question(text: "What is a struct?", answers: ["A reference type", "A value type", "A protocol", "A thread"], correct: 1),
    Question(text: "Which modifier runs async work tied to a view's life?", answers: [".onTapGesture", ".task", ".padding", ".sheet"], correct: 1),
    Question(text: "What does Sendable promise?", answers: ["Fast code", "Safe to share across concurrency domains", "Codable", "Equatable"], correct: 1),
    Question(text: "Which scene phase comes between active and background?", answers: ["paused", "inactive", "suspended", "idle"], correct: 1),
]

// MARK: The state machine

@MainActor @Observable
final class QuizGame {
    enum Phase: Equatable {
        case ready
        case asking(Int)                     // question index
        case answered(Int, choice: Int?)     // nil choice: the time ran out
        case finished
    }

    static let timeLimit = 15

    private(set) var phase = Phase.ready
    private(set) var score = 0
    private(set) var correctCount = 0
    private(set) var secondsLeft = timeLimit
    private(set) var questions: [Question] = []

    // Each event is only allowed in some phases; anything else is ignored.
    func start() {
        guard phase == .ready || phase == .finished else { return }
        questions = allQuestions.shuffled()
        score = 0
        correctCount = 0
        ask(0)
    }

    func choose(_ choice: Int) {
        guard case .asking(let index) = phase else { return }
        if choice == questions[index].correct {
            correctCount += 1
            score += 100 + secondsLeft * 10 // faster answers score more
        }
        phase = .answered(index, choice: choice)
        print("question \(index + 1): chose \(choice), score \(score)")
    }

    func tick() {
        guard case .asking(let index) = phase else { return }
        secondsLeft -= 1
        if secondsLeft == 0 {
            phase = .answered(index, choice: nil)
        }
    }

    func next() {
        guard case .answered(let index, _) = phase else { return }
        if index + 1 < questions.count {
            ask(index + 1)
        } else {
            phase = .finished
            print("finished: \(correctCount) of \(questions.count), score \(score)")
        }
    }

    private func ask(_ index: Int) {
        secondsLeft = Self.timeLimit
        phase = .asking(index)
    }
}

// MARK: Views

public struct Lesson: View {
    public init() {}

    @State private var game = QuizGame()
    @AppStorage("lesson198.best") private var best = 0

    public var body: some View {
        ZStack {
            LinearGradient(colors: [.indigo, .purple], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            Group {
                switch game.phase {
                case .ready:
                    StartView(best: best, start: game.start)
                case .asking(let index), .answered(let index, _):
                    QuestionView(game: game, index: index)
                        .id(index) // a new view per question, for the transition
                case .finished:
                    ResultView(game: game, best: best, playAgain: game.start)
                }
            }
            .transition(.asymmetric(insertion: .move(edge: .trailing).combined(with: .opacity),
                                    removal: .move(edge: .leading).combined(with: .opacity)))
        }
        .foregroundStyle(.white)
        .animation(.spring(duration: 0.5), value: game.phase)
        // A timer that ticks once a second, for as long as the lesson is open.
        .task {
            while !Task.isCancelled {
                try? await Task.sleep(for: .seconds(1))
                game.tick()
            }
        }
        .onChange(of: game.phase) {
            if game.phase == .finished, game.score > best { best = game.score }
        }
    }
}

struct StartView: View {
    let best: Int
    let start: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "questionmark.bubble.fill")
                .font(.system(size: 90))
                .symbolEffect(.bounce, options: .repeat(.periodic(delay: 2)))
            Text("Swift Quiz").font(.largeTitle.bold())
            Text("\(allQuestions.count) questions, \(QuizGame.timeLimit) seconds each.\nAnswer fast for more points.")
                .multilineTextAlignment(.center)
                .opacity(0.8)
            if best > 0 {
                Label("Best: \(best)", systemImage: "trophy.fill").font(.headline)
            }
            Button("Start", action: start)
                .font(.title2.bold())
                .padding(.horizontal, 50)
                .padding(.vertical, 14)
                .background(.white, in: .capsule)
                .foregroundStyle(.indigo)
        }
        .padding()
    }
}

struct QuestionView: View {
    let game: QuizGame
    let index: Int

    var body: some View {
        let question = game.questions[index]
        let chosen: Int?? = if case .answered(_, let choice) = game.phase { .some(choice) } else { .none }
        VStack(spacing: 20) {
            HStack {
                Text("Question \(index + 1) of \(game.questions.count)")
                Spacer()
                Text("\(game.score)").monospacedDigit().contentTransition(.numericText())
            }
            .font(.headline)
            ProgressView(value: Double(game.secondsLeft), total: Double(QuizGame.timeLimit))
                .tint(game.secondsLeft <= 5 ? .red : .white)
                .animation(.linear(duration: 1), value: game.secondsLeft)

            Spacer()
            Text(question.text)
                .font(.title.bold())
                .multilineTextAlignment(.center)
                .minimumScaleFactor(0.7)
            Spacer()

            ForEach(question.answers.indices, id: \.self) { answer in
                Button { game.choose(answer) } label: {
                    HStack {
                        Text(question.answers[answer])
                        Spacer()
                        if let chosen {
                            if answer == question.correct {
                                Image(systemName: "checkmark.circle.fill")
                            } else if answer == chosen {
                                Image(systemName: "xmark.circle.fill")
                            }
                        }
                    }
                    .font(.title3)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(color(for: answer, chosen: chosen, correct: question.correct), in: .rect(cornerRadius: 14))
                }
                .disabled(chosen != nil)
                // Shake a wrong answer: the effect runs when the value changes.
                .phaseAnimator([0, -10, 10, 0], trigger: chosen == .some(answer) && answer != question.correct) { content, offset in
                    content.offset(x: offset)
                } animation: { _ in .linear(duration: 0.08) }
            }

            if let chosen {
                Text(chosen == nil ? "Time's up!" : chosen == question.correct ? "Correct!" : "Not quite.")
                    .font(.headline)
                Button(index + 1 < game.questions.count ? "Next" : "See Results") { game.next() }
                    .font(.headline)
                    .padding(.horizontal, 40)
                    .padding(.vertical, 12)
                    .background(.white, in: .capsule)
                    .foregroundStyle(.indigo)
            }
        }
        .padding()
        .sensoryFeedback(trigger: chosen) { _, new in
            guard let new else { return nil }
            return new == question.correct ? .success : .error
        }
    }

    func color(for answer: Int, chosen: Int??, correct: Int) -> Color {
        guard chosen != nil else { return .white.opacity(0.18) }
        if answer == correct { return .green.opacity(0.8) }
        if chosen == .some(answer) { return .red.opacity(0.8) }
        return .white.opacity(0.1)
    }
}

struct ResultView: View {
    let game: QuizGame
    let best: Int
    let playAgain: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: game.correctCount >= 8 ? "trophy.fill" : "flag.checkered")
                .font(.system(size: 80))
                .symbolEffect(.bounce, value: game.score)
            Text("\(game.correctCount) of \(game.questions.count) correct").font(.title.bold())
            Text("Score: \(game.score)").font(.title2)
            Text(game.score >= best ? "A new best score!" : "Best: \(best)").opacity(0.8)
            Button("Play Again", action: playAgain)
                .font(.title3.bold())
                .padding(.horizontal, 40)
                .padding(.vertical, 12)
                .background(.white, in: .capsule)
                .foregroundStyle(.indigo)
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a "skip" event that's allowed only while asking, scores
// nothing, and moves straight to the next question.
