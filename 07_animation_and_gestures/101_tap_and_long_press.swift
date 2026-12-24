// 101: Tap and long press
//
// Buttons handle taps for you, but any view can respond to touches with a
// gesture modifier. .onTapGesture runs on a tap, or on a double tap with
// count: 2. .onLongPressGesture runs when the finger stays down long enough,
// and can report when the press starts and stops. Prefer Button for things
// that look like buttons: it works with VoiceOver and keyboards for free.
//
// Run: ./run 101

import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var taps = 0
    @State private var liked = false
    @State private var isPressing = false
    @State private var unlocked = false

    public var body: some View {
        VStack(spacing: 40) {
            // A single tap.
            Text("Tapped \(taps) times")
                .padding()
                .background(.blue.opacity(0.15), in: .capsule)
                .onTapGesture { taps += 1 }

            // A double tap. (Put a double tap before a single tap on the same
            // view, or the single tap fires first.)
            Image(systemName: liked ? "heart.fill" : "heart")
                .font(.system(size: 70))
                .foregroundStyle(.red)
                .onTapGesture(count: 2) { liked.toggle() }
            Text("Double-tap the heart")
                .foregroundStyle(.secondary)

            // Hold for a second. onPressingChanged reports the finger going
            // down and up, so the view can react before the press succeeds.
            Image(systemName: unlocked ? "lock.open.fill" : "lock.fill")
                .font(.system(size: 70))
                .foregroundStyle(unlocked ? .green : .primary)
                .scaleEffect(isPressing ? 1.3 : 1)
                .animation(.easeInOut(duration: 1), value: isPressing)
                .onLongPressGesture(minimumDuration: 1) {
                    unlocked.toggle()
                    print("long press finished")
                } onPressingChanged: { pressing in
                    isPressing = pressing
                }
            Text("Press and hold the lock")
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add .onTapGesture(count: 3) to the counter text, before the single
// tap, so a triple tap resets it to 0.
