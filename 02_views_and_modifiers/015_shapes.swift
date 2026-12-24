// 015: Shapes
//
// A Shape is a view that draws a path. It takes all the space it is offered,
// so give it a frame. You can fill it, stroke its outline, or both. SwiftUI
// has the common ones built in; for anything else, conform to Shape and
// return a Path from path(in:), drawn inside the rectangle you are given.
//
// Run: ./run 15

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 24) {
            HStack(spacing: 16) {
                Rectangle().fill(.blue)
                RoundedRectangle(cornerRadius: 16).fill(.green)
                Capsule().fill(.orange)
                Circle().fill(.pink)
            }
            .frame(height: 70)

            HStack(spacing: 16) {
                // stroke draws centered on the edge; strokeBorder draws inside it.
                Circle().stroke(.purple, lineWidth: 8)
                Circle().strokeBorder(.purple, lineWidth: 8)
                Ellipse().stroke(.teal, style: StrokeStyle(lineWidth: 4, dash: [8, 6]))
                // Different radius on each corner.
                UnevenRoundedRectangle(topLeadingRadius: 30, bottomTrailingRadius: 30)
                    .fill(.indigo)
            }
            .frame(height: 70)

            // Our own shapes, with a fill and a stroke at once.
            HStack(spacing: 30) {
                Triangle()
                    .fill(.yellow)
                    .stroke(.brown, lineWidth: 4)
                    .frame(width: 100, height: 90)
                Star(points: 5)
                    .fill(.red.gradient)
                    .frame(width: 100, height: 100)
            }
        }
        .padding()
    }
}

struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

struct Star: Shape {
    let points: Int

    func path(in rect: CGRect) -> Path {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let outer = min(rect.width, rect.height) / 2
        let inner = outer * 0.45
        var path = Path()
        // Go round the circle, alternating between the outer and inner radius.
        for i in 0..<(points * 2) {
            let angle = Double(i) * .pi / Double(points) - .pi / 2
            let radius = i.isMultiple(of: 2) ? outer : inner
            let point = CGPoint(x: center.x + radius * cos(angle), y: center.y + radius * sin(angle))
            if i == 0 { path.move(to: point) } else { path.addLine(to: point) }
        }
        path.closeSubpath()
        return path
    }
}

// path(in:) is the one thing a Shape must have. Leave it out, and:
// struct Blob: Shape {} // ERROR: type 'Blob' does not conform to protocol 'Shape'

// In UIKit you would draw the same path with UIBezierPath in a CAShapeLayer.

// TRY IT: make a Diamond shape, with a point in the middle of each edge.
