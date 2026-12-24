// Quiz 7: Animation and gestures (lessons 091-106)
//
// Replace each todo() with your own code, then run: ./quiz 7
// Check just one challenge, such as number 3: ./quiz 7 3
// Worked answers: quiz_answers.swift, next to this file

import SwiftUI
import QuizSupport // todo(), check() and expect()

// 1. An animation draws in-between values. Return the value a fraction of
// the way from `from` to `to`: 0 gives from, 1 gives to. (Lesson 091)
func interpolate(from: Double, to: Double, fraction: Double) -> Double {
    todo()
}

// 2. The same for a size, width and height each on their own. (Lesson 091)
func interpolate(from: CGSize, to: CGSize, fraction: Double) -> CGSize {
    todo()
}

// 3. An ease-in-out curve starts and ends slowly. Return the "smoothstep"
// curve for time t from 0 to 1: t * t * (3 - 2 * t). Keep t between 0 and 1
// first. (Lesson 092)
func easeInOut(_ t: Double) -> Double {
    todo()
}

// 4. Return the step after this one in a row of `count` steps, numbered from
// 0. After the last it wraps around to 0, as the Next button does.
// (Lesson 092)
func nextStep(after step: Int, count: Int) -> Int {
    todo()
}

// 5. Return the next phase of a looping PhaseAnimator: after the last phase
// it starts again from the first. (Lesson 096)
func nextPhase<Phase: Equatable>(after phase: Phase, in phases: [Phase]) -> Phase {
    todo()
}

// 6. Return how long a keyframe track lasts: the sum of its durations.
// (Lesson 097)
func trackLength(_ durations: [Double]) -> Double {
    todo()
}

// 7. A track of linear keyframes starts at `start`. Each keyframe moves to its
// target over its duration. Return the value at `time`. After the last
// keyframe, the value stays at the last target. (Lesson 097)
func value(at time: Double, start: Double, keyframes: [(target: Double, duration: Double)]) -> Double {
    todo()
}

// 8. Make the gauge animatable: animatableData should read and write level.
// (Lesson 098)
struct Gauge: Animatable {
    var level: Double

    var animatableData: Double {
        get {
            todo()
        }
        set {
            todo()
        }
    }
}

// 9. Return a pie slice's path: from the centre of rect, an arc starting at
// the top (-90 degrees) going clockwise round the screen for `fraction` of a
// full turn, then back to the centre. (Lesson 098)
func piePath(fraction: Double, in rect: CGRect) -> Path {
    todo()
}

// 10. Return the corners of a regular polygon around a centre, the first at
// the top (straight up from the centre, which is smaller y on screen), then
// going clockwise. Round each coordinate to the nearest whole number so the
// checks can compare them. (Lesson 098)
func corners(_ count: Int, radius: Double, center: CGPoint) -> [CGPoint] {
    todo()
}

// 11. A drag started with the card at `start` and has moved by `translation`.
// Return where the card is now. (Lesson 102)
func dragged(from start: CGSize, by translation: CGSize) -> CGSize {
    todo()
}

// 12. When a drag ends, a card dropped more than 200 points from the middle
// (.zero) snaps back to .zero; otherwise it stays. (Lesson 102)
func dropped(at position: CGSize) -> CGSize {
    todo()
}

// 13. Name the direction of a swipe from its translation: "left", "right",
// "up" or "down", whichever way it moved further. (Lesson 102)
func direction(of translation: CGSize) -> String {
    todo()
}

// 14. A pinch ended. Return the new scale, kept between 0.5 and 3.
// (Lesson 103)
func scale(_ current: Double, afterPinch magnification: Double) -> Double {
    todo()
}

// 15. Add a rotation to an angle, and return the result in degrees from 0 up
// to (not including) 360. (Lesson 103)
func rotated(_ angle: Angle, by rotation: Angle) -> Double {
    todo()
}

// 16. A scroll transition's phase.value runs from -1 through 0 to 1. Return
// the scale for a card: 1 when fully visible (0), shrinking evenly to 0.8 at
// either edge. (Lesson 105)
func cardScale(phaseValue: Double) -> Double {
    todo()
}

// 17. Choose the feedback for a stepper that moved from old to new: .warning
// at either limit (0 or `limit`), otherwise .increase or .decrease.
// (Lesson 106)
func feedback(old: Int, new: Int, limit: Int) -> SensoryFeedback {
    todo()
}

// ---------------------------------------------------------------------------
// The checks for your answers. There is nothing to change below.
// ---------------------------------------------------------------------------

check(1, "interpolate") {
    expect(interpolate(from: 0, to: 100, fraction: 0.25), 25)
    expect(interpolate(from: 10, to: 20, fraction: 0), 10)
    expect(interpolate(from: 10, to: 20, fraction: 1), 20)
    expect(interpolate(from: 50, to: 0, fraction: 0.5), 25)
}

check(2, "interpolateSize") {
    expect(interpolate(from: CGSize(width: 100, height: 100), to: CGSize(width: 200, height: 50), fraction: 0.5),
           CGSize(width: 150, height: 75))
}

check(3, "easeInOut") {
    expect(easeInOut(0), 0)
    expect(easeInOut(1), 1)
    expect(easeInOut(0.5), 0.5)
    expect(easeInOut(0.25), 0.15625, within: 0.0001)
    expect(easeInOut(2), 1)
    expect(easeInOut(-1), 0)
}

check(4, "nextStep") {
    expect(nextStep(after: 0, count: 4), 1)
    expect(nextStep(after: 3, count: 4), 0)
}

check(5, "nextPhase") {
    expect(nextPhase(after: "rest", in: ["rest", "grow", "glow"]), "grow")
    expect(nextPhase(after: "glow", in: ["rest", "grow", "glow"]), "rest")
    expect(nextPhase(after: false, in: [false, true]), true)
}

check(6, "trackLength") {
    expect(trackLength([0.4, 0.4, 0.3]), 1.1, within: 0.0001)
    expect(trackLength([]), 0)
}

check(7, "valueAtTime") {
    let keyframes: [(target: Double, duration: Double)] = [(200, 0.5), (0, 0.5)]
    expect(value(at: 0, start: 0, keyframes: keyframes), 0, within: 0.0001)
    expect(value(at: 0.25, start: 0, keyframes: keyframes), 100, within: 0.0001)
    expect(value(at: 0.5, start: 0, keyframes: keyframes), 200, within: 0.0001)
    expect(value(at: 0.75, start: 0, keyframes: keyframes), 100, within: 0.0001)
    expect(value(at: 5, start: 0, keyframes: keyframes), 0, within: 0.0001)
    expect(value(at: 1, start: 7, keyframes: []), 7, within: 0.0001)
}

check(8, "Gauge") {
    var gauge = Gauge(level: 0.3)
    expect(gauge.animatableData, 0.3)
    gauge.animatableData = 0.9
    expect(gauge.level, 0.9)
}

check(9, "piePath") {
    let rect = CGRect(x: 0, y: 0, width: 100, height: 100)
    let quarter = piePath(fraction: 0.25, in: rect)
    // A quarter from the top, clockwise: the top-right quarter of the circle.
    expect(quarter.contains(CGPoint(x: 70, y: 30)), "the top-right should be inside")
    expect(!quarter.contains(CGPoint(x: 30, y: 30)), "the top-left should be outside")
    expect(!quarter.contains(CGPoint(x: 70, y: 70)), "the bottom-right should be outside")
    let half = piePath(fraction: 0.5, in: rect)
    expect(half.contains(CGPoint(x: 70, y: 70)), "a half should hold the bottom-right")
    expect(!half.contains(CGPoint(x: 30, y: 70)), "a half should not hold the bottom-left")
}

check(10, "corners") {
    let center = CGPoint(x: 100, y: 100)
    expect(corners(4, radius: 50, center: center),
           [CGPoint(x: 100, y: 50), CGPoint(x: 150, y: 100), CGPoint(x: 100, y: 150), CGPoint(x: 50, y: 100)])
    expect(corners(3, radius: 10, center: .zero).count, 3)
    expect(corners(3, radius: 10, center: .zero).first, CGPoint(x: 0, y: -10))
}

check(11, "dragged") {
    expect(dragged(from: CGSize(width: 10, height: 20), by: CGSize(width: 5, height: -30)),
           CGSize(width: 15, height: -10))
}

check(12, "dropped") {
    expect(dropped(at: CGSize(width: 100, height: 100)), CGSize(width: 100, height: 100))
    expect(dropped(at: CGSize(width: 150, height: 150)), .zero)
    expect(dropped(at: CGSize(width: 0, height: -201)), .zero)
}

check(13, "direction") {
    expect(direction(of: CGSize(width: -80, height: 10)), "left")
    expect(direction(of: CGSize(width: 80, height: -10)), "right")
    expect(direction(of: CGSize(width: 5, height: -60)), "up")
    expect(direction(of: CGSize(width: -5, height: 60)), "down")
}

check(14, "scale") {
    expect(scale(1, afterPinch: 2), 2)
    expect(scale(2, afterPinch: 2), 3)
    expect(scale(1, afterPinch: 0.1), 0.5)
}

check(15, "rotated") {
    expect(rotated(.degrees(350), by: .degrees(20)), 10, within: 0.0001)
    expect(rotated(.degrees(10), by: .degrees(-30)), 340, within: 0.0001)
    expect(rotated(.zero, by: .degrees(90)), 90, within: 0.0001)
    expect(rotated(.degrees(180), by: .degrees(180)), 0, within: 0.0001)
}

check(16, "cardScale") {
    expect(cardScale(phaseValue: 0), 1, within: 0.0001)
    expect(cardScale(phaseValue: 1), 0.8, within: 0.0001)
    expect(cardScale(phaseValue: -0.5), 0.9, within: 0.0001)
}

check(17, "feedback") {
    expect(feedback(old: 1, new: 2, limit: 5), .increase)
    expect(feedback(old: 3, new: 2, limit: 5), .decrease)
    expect(feedback(old: 4, new: 5, limit: 5), .warning)
    expect(feedback(old: 1, new: 0, limit: 5), .warning)
}

finish()
