// 044: @Bindable: bindings to a model's properties
//
// Controls such as TextField and Toggle need a binding. A model held in
// @State gives you `$model.name` for free. A child that only receives the
// model gets it with `@Bindable`: it doesn't own the model, it only lets you
// write `$model.property` to make bindings to it.
//
// Run: ./run 44

import SwiftUI

@Observable
final class Profile {
    var name = "Ada"
    var wantsNewsletter = false
    var age = 36
}

// The editor changes the model it is given. @Bindable makes $profile work.
struct ProfileEditor: View {
    @Bindable var profile: Profile

    var body: some View {
        Form {
            TextField("Name", text: $profile.name)
            Toggle("Newsletter", isOn: $profile.wantsNewsletter)
            Stepper("Age: \(profile.age)", value: $profile.age, in: 0...130)
        }
    }
}

// Only reads, so a plain property is enough.
struct ProfileSummary: View {
    let profile: Profile
    // Without @Bindable there is no $profile to make bindings from.
    // var field: some View { TextField("Name", text: $profile.name) } // ERROR: cannot find '$profile' in scope

    var body: some View {
        Text("\(profile.name), \(profile.age)\(profile.wantsNewsletter ? ", subscribed" : "")")
            .font(.headline)
            .padding()
    }
}

public struct Lesson: View {
    @State private var profile = Profile()

    public init() {}

    public var body: some View {
        VStack(spacing: 0) {
            // Both views share one object: edits show up in the summary at once.
            ProfileSummary(profile: profile)
            ProfileEditor(profile: profile)

            // The owner can make bindings too, through @State.
            Toggle("Newsletter (from the owner)", isOn: $profile.wantsNewsletter)
                .padding()
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: give Profile an `email` property and add a TextField for it to the
// editor. Do you need to change ProfileSummary for it to compile?
