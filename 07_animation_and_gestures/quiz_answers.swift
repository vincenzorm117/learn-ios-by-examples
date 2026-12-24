// Worked answers for quiz 7: Animation and gestures
//
// There is often more than one good answer. If the checks pass, yours is fine.

import SwiftUI

// 1. An animation draws in-between values. Return the value a fraction of
// the way from `from` to `to`: 0 gives from, 1 gives to. (Lesson 091)
func interpolate(from: Double, to: Double, fraction: Double) -> Double {
    from + (to - from) * fraction
}

// 2. The same for a size, width and height each on their own. (Lesson 091)
func interpolate(from: CGSize, to: CGSize, fraction: Double) -> CGSize {
    CGSize(width: from.width + (to.width - from.width) * fraction,
           height: from.height + (to.height - from.height) * fraction)
}

// 3. An ease-in-out curve starts and ends slowly. Return the "smoothstep"
// curve for time t from 0 to 1: t * t * (3 - 2 * t). Keep t between 0 and 1
// first. (Lesson 092)
func easeInOut(_ t: Double) -> Double {
    let t = min(max(t, 0), 1)
    return t * t * (3 - 2 * t)
}

// 4. Return the step after this one in a row of `count` steps, numbered from
// 0. After the last it wraps around to 0, as the Next button does.
// (Lesson 092)
func nextStep(after step: Int, count: Int) -> Int {
    (step + 1) % count
}

// 5. Return the next phase of a looping PhaseAnimator: after the last phase
// it starts again from the first. (Lesson 096)
func nextPhase<Phase: Equatable>(after phase: Phase, in phases: [Phase]) -> Phase {
    let index = phases.firstIndex(of: phase) ?? 0
    return phases[(index + 1) % phases.count]
}

// 6. Return how long a keyframe track lasts: the sum of its durations.
// (Lesson 097)
func trackLength(_ durations: [Double]) -> Double {
    durations.reduce(0, +)
}

// 7. A track of linear keyframes starts at `start`. Each keyframe moves to its
// target over its duration. Return the value at `time`. After the last
// keyframe, the value stays at the last target. (Lesson 097)
func value(at time: Double, start: Double, keyframes: [(target: Double, duration: Double)]) -> Double {
    var from = start
    var elapsed = 0.0
    for keyframe in keyframes {
        if time < elapsed + keyframe.duration {
            let fraction = (time - elapsed) / keyframe.duration
            return from + (keyframe.target - from) * fraction
        }
        elapsed += keyframe.duration
        from = keyframe.target
    }
    return from
}

// 8. Make the gauge animatable: animatableData should read and write level.
// (Lesson 098)
struct Gauge: Animatable {
    var level: Double

    var animatableData: Double {
        get {
            level
        }
        set {
            level = newValue
        }
    }
}

// 9. Return a pie slice's path: from the centre of rect, an arc starting at
// the top (-90 degrees) going clockwise round the screen for `fraction` of a
// full turn, then back to the centre. (Lesson 098)
func piePath(fraction: Double, in rect: CGRect) -> Path {
    let center = CGPoint(x: rect.midX, y: rect.midY)
    var path = Path()
    path.move(to: center)
    path.addArc(center: center, radius: min(rect.width, rect.height) / 2,
                startAngle: .degrees(-90), endAngle: .degrees(-90 + 360 * fraction),
                clockwise: false)
    path.closeSubpath()
    return path
}

// 10. Return the corners of a regular polygon around a centre, the first at
// the top (straight up from the centre, which is smaller y on screen), then
// going clockwise. Round each coordinate to the nearest whole number so the
// checks can compare them. (Lesson 098)
func corners(_ count: Int, radius: Double, center: CGPoint) -> [CGPoint] {
    (0..<count).map { i in
        let angle = Double(i) / Double(count) * 2 * .pi - .pi / 2
        return CGPoint(x: (center.x + radius * cos(angle)).rounded(),
                       y: (center.y + radius * sin(angle)).rounded())
    }
}

// 11. A drag started with the card at `start` and has moved by `translation`.
// Return where the card is now. (Lesson 102)
func dragged(from start: CGSize, by translation: CGSize) -> CGSize {
    CGSize(width: start.width + translation.width, height: start.height + translation.height)
}

// 12. When a drag ends, a card dropped more than 200 points from the middle
// (.zero) snaps back to .zero; otherwise it stays. (Lesson 102)
func dropped(at position: CGSize) -> CGSize {
    let distance = (position.width * position.width + position.height * position.height).squareRoot()
    return distance > 200 ? .zero : position
}

// 13. Name the direction of a swipe from its translation: "left", "right",
// "up" or "down", whichever way it moved further. (Lesson 102)
func direction(of translation: CGSize) -> String {
    if abs(translation.width) >= abs(translation.height) {
        return translation.width < 0 ? "left" : "right"
    }
    return translation.height < 0 ? "up" : "down"
}

// 14. A pinch ended. Return the new scale, kept between 0.5 and 3.
// (Lesson 103)
func scale(_ current: Double, afterPinch magnification: Double) -> Double {
    min(max(current * magnification, 0.5), 3)
}

// 15. Add a rotation to an angle, and return the result in degrees from 0 up
// to (not including) 360. (Lesson 103)
func rotated(_ angle: Angle, by rotation: Angle) -> Double {
    let degrees = (angle + rotation).degrees.truncatingRemainder(dividingBy: 360)
    return degrees < 0 ? degrees + 360 : degrees
}

// 16. A scroll transition's phase.value runs from -1 through 0 to 1. Return
// the scale for a card: 1 when fully visible (0), shrinking evenly to 0.8 at
// either edge. (Lesson 105)
func cardScale(phaseValue: Double) -> Double {
    1 - abs(phaseValue) * 0.2
}

// 17. Choose the feedback for a stepper that moved from old to new: .warning
// at either limit (0 or `limit`), otherwise .increase or .decrease.
// (Lesson 106)
func feedback(old: Int, new: Int, limit: Int) -> SensoryFeedback {
    if new == 0 || new == limit { return .warning }
    return new > old ? .increase : .decrease
}
