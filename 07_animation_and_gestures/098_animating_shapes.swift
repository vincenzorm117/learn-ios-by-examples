// 098: Animating shapes
//
// SwiftUI can animate a custom Shape's properties only if it knows which ones
// to interpolate. The classic way is animatableData: a property that SwiftUI
// sets to each in-between value during the animation. From iOS 26 the
// @Animatable macro writes animatableData for you, from every stored property
// that can be animated; mark the others @AnimatableIgnored.
//
// Run: ./run 98

import SwiftUI

// A pie slice that fills from 0 to 1.
struct Pie: Shape {
    var fraction: Double

    // Without this, SwiftUI can't see inside the shape, so a change of
    // fraction would jump straight to the end.
    var animatableData: Double {
        get { fraction }
        set { fraction = newValue }
    }

    func path(in rect: CGRect) -> Path {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        var path = Path()
        path.move(to: center)
        path.addArc(center: center, radius: min(rect.width, rect.height) / 2,
                    startAngle: .degrees(-90), endAngle: .degrees(-90 + 360 * fraction),
                    clockwise: false)
        path.closeSubpath()
        return path
    }
}

// A polygon with any number of corners. The macro animates `corners`, and
// `inset` is left out.
@Animatable
struct Polygon: Shape {
    var corners: Double
    @AnimatableIgnored var inset: CGFloat = 0

    func path(in rect: CGRect) -> Path {
        let r = rect.insetBy(dx: inset, dy: inset)
        let center = CGPoint(x: r.midX, y: r.midY)
        let radius = min(r.width, r.height) / 2
        var path = Path()
        // A fractional corner count makes in-between shapes during the change.
        let steps = Int(corners.rounded(.up))
        for i in 0..<steps {
            let angle = (Double(i) / corners) * 2 * .pi - .pi / 2
            let point = CGPoint(x: center.x + radius * cos(angle), y: center.y + radius * sin(angle))
            if i == 0 { path.move(to: point) } else { path.addLine(to: point) }
        }
        path.closeSubpath()
        return path
    }
}

public struct Lesson: View {
    public init() {}

    @State private var fraction = 0.25
    @State private var corners = 3.0

    public var body: some View {
        VStack(spacing: 30) {
            Pie(fraction: fraction)
                .fill(.blue.gradient)
                .frame(width: 180, height: 180)
            Button("Fill to a random amount") {
                withAnimation(.smooth(duration: 0.8)) { fraction = .random(in: 0.05...1) }
            }

            Polygon(corners: corners, inset: 4)
                .fill(.orange.gradient)
                .frame(width: 180, height: 180)
            Stepper("Corners: \(Int(corners))", value: $corners.animation(.smooth(duration: 0.8)),
                    in: 3...10)
                .padding(.horizontal, 60)
        }
        .buttonStyle(.bordered)
    }
}

#Preview {
    Lesson()
}

// TRY IT: delete animatableData from Pie and tap the button. The slice jumps,
// because SwiftUI no longer knows how to make the in-between shapes.
