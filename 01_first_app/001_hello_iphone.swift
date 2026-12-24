// 001: Hello, iPhone
//
// Every lesson in this course is one screen: a type named `Lesson`. The host
// app (in App/) finds it and shows it, so you don't need a project of your
// own for each lesson. Here the screen is a SwiftUI view. `public` lets the
// host app, which is another module, see it.
//
// Run: ./run 1

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "iphone")
                .font(.system(size: 64))
                .foregroundStyle(.tint)
            Text("Hello, iPhone!")
                .font(.largeTitle)
        }
    }
}

// TRY IT: change the symbol name to "swift" and the text to your own name.
