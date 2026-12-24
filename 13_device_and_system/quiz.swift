// Quiz 13: Device and system (lessons 163-176)
//
// Replace each todo() with your own code, then run: ./quiz 13
// Check just one challenge, such as number 3: ./quiz 13 3
// Worked answers: quiz_answers.swift, next to this file

import QuizSupport // todo(), check() and expect()
import AVFoundation
import CoreLocation
import MapKit
import UIKit
import UniformTypeIdentifiers
import UserNotifications

// Two places for the checks to use.
let london = CLLocationCoordinate2D(latitude: 51.5072, longitude: -0.1276)
let paris = CLLocationCoordinate2D(latitude: 48.8566, longitude: 2.3522)

// 1. Is a picked file an image of any kind (PNG, JPEG, HEIC...)? Ask the
// UTType whether it conforms to .image. (Lesson 163)
func isImage(_ type: UTType) -> Bool {
    todo()
}

// 2. Which source should the image picker use? The camera when there is
// one, otherwise the photo library. (Lesson 164)
func pickerSource(cameraAvailable: Bool) -> UIImagePickerController.SourceType {
    todo()
}

// 3. The distance between two coordinates in kilometres. CLLocation has a
// distance(from:) method that gives metres. (Lesson 165)
func distanceInKilometres(_ a: CLLocationCoordinate2D, _ b: CLLocationCoordinate2D) -> Double {
    todo()
}

// 4. Describe a location permission: "ask" when not determined yet,
// "allowed" for when in use or always, and "no" for denied or restricted.
// (Lesson 165)
func permissionText(_ status: CLAuthorizationStatus) -> String {
    todo()
}

// 5. A square region around a centre, `degrees` wide and high. (Lesson 166)
func region(around center: CLLocationCoordinate2D, degrees: Double) -> MKCoordinateRegion {
    todo()
}

// 6. A region that shows every coordinate: its centre halfway between the
// smallest and largest latitude (and longitude), and its span the
// difference between them. (Lesson 167)
func regionShowing(_ points: [CLLocationCoordinate2D]) -> MKCoordinateRegion {
    todo()
}

// 7. A notification request with the identifier "reminder", the given
// title and body, that fires once after `seconds`. (Lesson 168)
func reminder(title: String, body: String, after seconds: TimeInterval) -> UNNotificationRequest {
    todo()
}

// 8. What willPresent should return: a banner and a sound when the app
// wants to show notifications in the foreground, nothing otherwise.
// (Lesson 168)
func foregroundOptions(show: Bool) -> UNNotificationPresentationOptions {
    todo()
}

// 9. Pick an impact style for a strength: 1 or less is light, 2 is medium,
// and 3 or more is heavy. (Lesson 169)
func impactStyle(strength: Int) -> UIImpactFeedbackGenerator.FeedbackStyle {
    todo()
}

// 10. A Maps link that searches for a place: maps://?q=..., with the query
// encoded by URLComponents. (Lesson 171)
func mapsURL(searching query: String) -> URL {
    todo()
}

// 11. A tel: link for a phone number as people type it. Keep only the
// digits and a leading +. Return nil if there are no digits. (Lesson 171)
func phoneURL(_ number: String) -> URL? {
    todo()
}

// 12. Should a custom openURL action keep this link in the app? Yes for
// https links to example.com, no for anything else. (Lesson 171)
func keepsInApp(_ url: URL) -> Bool {
    todo()
}

// 13. Make a small HTML page for a web view, with the text in a <p>. Text
// is not HTML, so replace & < and > with &amp; &lt; and &gt; first (& first
// of all). (Lesson 172)
func htmlPage(text: String) -> String {
    todo()
}

// 14. Describe a battery level: "unknown" for a negative level (as in the
// Simulator), otherwise a whole percentage such as "42%". (Lesson 174)
func batteryText(level: Float) -> String {
    todo()
}

// 15. Should the app cut back on work? Yes when the thermal state is
// serious or critical. (Lesson 174)
func shouldSlowDown(_ state: ProcessInfo.ThermalState) -> Bool {
    todo()
}

// 16. Make an utterance of the text, with the rate kept between
// AVSpeechUtteranceMinimumSpeechRate and AVSpeechUtteranceMaximumSpeechRate.
// (Lesson 175)
func utterance(_ text: String, rate: Float) -> AVSpeechUtterance {
    todo()
}

// 17. Keep only the file names whose extension is a kind of text. Use
// UTType(filenameExtension:). (Lesson 176)
func textFiles(_ names: [String]) -> [String] {
    todo()
}

// 18. Describe a picked file: its name and size, such as "notes.txt, 2 kB".
// Format the size with .byteCount(style: .file). (Lesson 176)
func fileSummary(name: String, bytes: Int64) -> String {
    todo()
}

// ---------------------------------------------------------------------------
// The checks for your answers. There is nothing to change below.
// ---------------------------------------------------------------------------

check(1, "isImage") {
    expect(isImage(.png), true)
    expect(isImage(.heic), true)
    expect(isImage(.pdf), false)
}

check(2, "pickerSource") {
    expect(pickerSource(cameraAvailable: true), .camera)
    expect(pickerSource(cameraAvailable: false), .photoLibrary)
}

check(3, "distanceInKilometres") {
    expect(distanceInKilometres(london, paris), 344, within: 2)
    expect(distanceInKilometres(london, london), 0, within: 0.001)
}

check(4, "permissionText") {
    expect(permissionText(.notDetermined), "ask")
    expect(permissionText(.authorizedWhenInUse), "allowed")
    expect(permissionText(.authorizedAlways), "allowed")
    expect(permissionText(.denied), "no")
    expect(permissionText(.restricted), "no")
}

check(5, "region") {
    let r = region(around: paris, degrees: 0.5)
    expect(r.center.latitude, 48.8566, within: 0.0001)
    expect(r.center.longitude, 2.3522, within: 0.0001)
    expect(r.span.latitudeDelta, 0.5, within: 0.0001)
    expect(r.span.longitudeDelta, 0.5, within: 0.0001)
}

check(6, "regionShowing") {
    let r = regionShowing([london, paris, CLLocationCoordinate2D(latitude: 50, longitude: 1)])
    expect(r.center.latitude, (51.5072 + 48.8566) / 2, within: 0.0001)
    expect(r.center.longitude, (-0.1276 + 2.3522) / 2, within: 0.0001)
    expect(r.span.latitudeDelta, 51.5072 - 48.8566, within: 0.0001)
    expect(r.span.longitudeDelta, 2.3522 + 0.1276, within: 0.0001)
}

check(7, "reminder") {
    let request = reminder(title: "Tea", body: "It's ready", after: 90)
    expect(request.identifier, "reminder")
    expect(request.content.title, "Tea")
    expect(request.content.body, "It's ready")
    let trigger = request.trigger as? UNTimeIntervalNotificationTrigger
    expect(trigger?.timeInterval, 90)
    expect(trigger?.repeats, false)
}

check(8, "foregroundOptions") {
    expect(foregroundOptions(show: true), [.banner, .sound])
    expect(foregroundOptions(show: false), [])
}

check(9, "impactStyle") {
    expect(impactStyle(strength: 0), .light)
    expect(impactStyle(strength: 1), .light)
    expect(impactStyle(strength: 2), .medium)
    expect(impactStyle(strength: 7), .heavy)
}

check(10, "mapsURL") {
    expect(mapsURL(searching: "Eiffel Tower").absoluteString, "maps://?q=Eiffel%20Tower")
}

check(11, "phoneURL") {
    expect(phoneURL("+44 20 7946 0000")?.absoluteString, "tel:+442079460000")
    expect(phoneURL("(555) 010-0199")?.absoluteString, "tel:5550100199")
    expect(phoneURL("none"), nil)
}

check(12, "keepsInApp") {
    expect(keepsInApp(URL(string: "https://example.com/guide")!), true)
    expect(keepsInApp(URL(string: "http://example.com/guide")!), false)
    expect(keepsInApp(URL(string: "https://swift.org")!), false)
}

check(13, "htmlPage") {
    expect(htmlPage(text: "Hello"), "<html><body><p>Hello</p></body></html>")
    expect(htmlPage(text: "a < b & c"), "<html><body><p>a &lt; b &amp; c</p></body></html>")
}

check(14, "batteryText") {
    expect(batteryText(level: -1), "unknown")
    expect(batteryText(level: 0.42), "42%")
    expect(batteryText(level: 1), "100%")
}

check(15, "shouldSlowDown") {
    expect(shouldSlowDown(.nominal), false)
    expect(shouldSlowDown(.fair), false)
    expect(shouldSlowDown(.serious), true)
    expect(shouldSlowDown(.critical), true)
}

check(16, "utterance") {
    let normal = utterance("Hello", rate: 0.5)
    expect(normal.speechString, "Hello")
    expect(normal.rate, 0.5)
    expect(utterance("Fast", rate: 9).rate, AVSpeechUtteranceMaximumSpeechRate)
    expect(utterance("Slow", rate: -1).rate, AVSpeechUtteranceMinimumSpeechRate)
}

check(17, "textFiles") {
    expect(textFiles(["notes.txt", "photo.jpg", "data.json", "page.html", "song.mp3"]), ["notes.txt", "data.json", "page.html"])
}

check(18, "fileSummary") {
    expect(fileSummary(name: "notes.txt", bytes: 2000), "notes.txt, 2 kB")
    expect(fileSummary(name: "empty.txt", bytes: 0), "empty.txt, Zero kB")
}

finish()
