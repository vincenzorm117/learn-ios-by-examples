// 175: Speaking text
//
// AVSpeechSynthesizer reads text aloud with the system voices, offline. Make
// an AVSpeechUtterance with the text, a voice and a rate, and pass it to
// speak(). Keep the synthesizer alive while it talks: if it's freed, the
// speech stops. Its delegate reports progress, here the word being spoken.
// The Simulator speaks through your Mac's speakers.
//
// Run: ./run 175

import AVFoundation
import SwiftUI

// An observable wrapper that owns the synthesizer and is its delegate.
@MainActor @Observable
final class Speaker: NSObject, AVSpeechSynthesizerDelegate {
    private let synthesizer = AVSpeechSynthesizer()
    var isSpeaking = false
    var currentWord: NSRange?

    override init() {
        super.init()
        synthesizer.delegate = self
    }

    func speak(_ text: String, language: String, rate: Float) {
        let utterance = AVSpeechUtterance(string: text)
        // nil when no voice for the language is installed: then the default.
        utterance.voice = AVSpeechSynthesisVoice(language: language)
        utterance.rate = rate // from AVSpeechUtteranceMinimumSpeechRate to ...Maximum
        synthesizer.stopSpeaking(at: .immediate)
        synthesizer.speak(utterance)
    }

    func stop() { synthesizer.stopSpeaking(at: .word) }

    // The delegate methods may be called on any thread, so they are
    // nonisolated and hop back to the main actor to change state.
    nonisolated func speechSynthesizer(_ s: AVSpeechSynthesizer, didStart utterance: AVSpeechUtterance) {
        Task { @MainActor in self.isSpeaking = true }
    }

    nonisolated func speechSynthesizer(_ s: AVSpeechSynthesizer, willSpeakRangeOfSpeechString range: NSRange, utterance: AVSpeechUtterance) {
        Task { @MainActor in self.currentWord = range }
    }

    nonisolated func speechSynthesizer(_ s: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
        print("finished speaking")
        Task { @MainActor in self.isSpeaking = false; self.currentWord = nil }
    }

    nonisolated func speechSynthesizer(_ s: AVSpeechSynthesizer, didCancel utterance: AVSpeechUtterance) {
        Task { @MainActor in self.isSpeaking = false; self.currentWord = nil }
    }
}

public struct Lesson: View {
    public init() {}

    @State private var speaker = Speaker()
    @State private var text = "Hello! I am reading this text out loud, one word at a time."
    @State private var language = "en-US"
    @State private var rate = AVSpeechUtteranceDefaultSpeechRate

    // The text with the current word highlighted.
    var highlighted: AttributedString {
        var result = AttributedString(text)
        if let range = speaker.currentWord, let swiftRange = Range(range, in: text),
           let attributed = Range(swiftRange, in: result) {
            result[attributed].backgroundColor = .yellow.opacity(0.6)
        }
        return result
    }

    public var body: some View {
        Form {
            Section("Text") {
                TextField("Text", text: $text, axis: .vertical).lineLimit(3...6)
                Text(highlighted).font(.title3)
            }
            Section("Voice") {
                Picker("Language", selection: $language) {
                    Text("English (US)").tag("en-US")
                    Text("English (UK)").tag("en-GB")
                    Text("French").tag("fr-FR")
                }
                Slider(value: $rate, in: AVSpeechUtteranceMinimumSpeechRate...AVSpeechUtteranceMaximumSpeechRate) {
                    Text("Rate")
                } minimumValueLabel: { Image(systemName: "tortoise") } maximumValueLabel: { Image(systemName: "hare") }
            }
            Section {
                if speaker.isSpeaking {
                    Button("Stop", systemImage: "stop.fill", role: .destructive) { speaker.stop() }
                } else {
                    Button("Speak", systemImage: "speaker.wave.2.fill") {
                        speaker.speak(text, language: language, rate: rate)
                    }
                }
            }
        }
    }
}

// TRY IT: list the voices with AVSpeechSynthesisVoice.speechVoices() and let
// the user pick one by its name.
