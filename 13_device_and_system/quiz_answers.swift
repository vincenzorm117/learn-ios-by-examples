// Worked answers for quiz 13: Device and system
//
// There is often more than one good answer. If the checks pass, yours is fine.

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
    type.conforms(to: .image)
}

// 2. Which source should the image picker use? The camera when there is
// one, otherwise the photo library. (Lesson 164)
func pickerSource(cameraAvailable: Bool) -> UIImagePickerController.SourceType {
    cameraAvailable ? .camera : .photoLibrary
}

// 3. The distance between two coordinates in kilometres. CLLocation has a
// distance(from:) method that gives metres. (Lesson 165)
func distanceInKilometres(_ a: CLLocationCoordinate2D, _ b: CLLocationCoordinate2D) -> Double {
    let from = CLLocation(latitude: a.latitude, longitude: a.longitude)
    let to = CLLocation(latitude: b.latitude, longitude: b.longitude)
    return from.distance(from: to) / 1000
}

// 4. Describe a location permission: "ask" when not determined yet,
// "allowed" for when in use or always, and "no" for denied or restricted.
// (Lesson 165)
func permissionText(_ status: CLAuthorizationStatus) -> String {
    switch status {
    case .notDetermined: "ask"
    case .authorizedWhenInUse, .authorizedAlways: "allowed"
    default: "no"
    }
}

// 5. A square region around a centre, `degrees` wide and high. (Lesson 166)
func region(around center: CLLocationCoordinate2D, degrees: Double) -> MKCoordinateRegion {
    MKCoordinateRegion(center: center, span: MKCoordinateSpan(latitudeDelta: degrees, longitudeDelta: degrees))
}

// 6. A region that shows every coordinate: its centre halfway between the
// smallest and largest latitude (and longitude), and its span the
// difference between them. (Lesson 167)
func regionShowing(_ points: [CLLocationCoordinate2D]) -> MKCoordinateRegion {
    let latitudes = points.map(\.latitude)
    let longitudes = points.map(\.longitude)
    let minLat = latitudes.min() ?? 0, maxLat = latitudes.max() ?? 0
    let minLon = longitudes.min() ?? 0, maxLon = longitudes.max() ?? 0
    return MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: (minLat + maxLat) / 2, longitude: (minLon + maxLon) / 2),
        span: MKCoordinateSpan(latitudeDelta: maxLat - minLat, longitudeDelta: maxLon - minLon)
    )
}

// 7. A notification request with the identifier "reminder", the given
// title and body, that fires once after `seconds`. (Lesson 168)
func reminder(title: String, body: String, after seconds: TimeInterval) -> UNNotificationRequest {
    let content = UNMutableNotificationContent()
    content.title = title
    content.body = body
    let trigger = UNTimeIntervalNotificationTrigger(timeInterval: seconds, repeats: false)
    return UNNotificationRequest(identifier: "reminder", content: content, trigger: trigger)
}

// 8. What willPresent should return: a banner and a sound when the app
// wants to show notifications in the foreground, nothing otherwise.
// (Lesson 168)
func foregroundOptions(show: Bool) -> UNNotificationPresentationOptions {
    show ? [.banner, .sound] : []
}

// 9. Pick an impact style for a strength: 1 or less is light, 2 is medium,
// and 3 or more is heavy. (Lesson 169)
func impactStyle(strength: Int) -> UIImpactFeedbackGenerator.FeedbackStyle {
    switch strength {
    case ...1: .light
    case 2: .medium
    default: .heavy
    }
}

// 10. A Maps link that searches for a place: maps://?q=..., with the query
// encoded by URLComponents. (Lesson 171)
func mapsURL(searching query: String) -> URL {
    var components = URLComponents()
    components.scheme = "maps"
    components.host = ""
    components.queryItems = [URLQueryItem(name: "q", value: query)]
    return components.url!
}

// 11. A tel: link for a phone number as people type it. Keep only the
// digits and a leading +. Return nil if there are no digits. (Lesson 171)
func phoneURL(_ number: String) -> URL? {
    let digits = number.filter(\.isNumber)
    guard !digits.isEmpty else { return nil }
    let plus = number.trimmingCharacters(in: .whitespaces).hasPrefix("+") ? "+" : ""
    return URL(string: "tel:\(plus)\(digits)")
}

// 12. Should a custom openURL action keep this link in the app? Yes for
// https links to example.com, no for anything else. (Lesson 171)
func keepsInApp(_ url: URL) -> Bool {
    url.scheme == "https" && url.host == "example.com"
}

// 13. Make a small HTML page for a web view, with the text in a <p>. Text
// is not HTML, so replace & < and > with &amp; &lt; and &gt; first (& first
// of all). (Lesson 172)
func htmlPage(text: String) -> String {
    let escaped = text
        .replacingOccurrences(of: "&", with: "&amp;")
        .replacingOccurrences(of: "<", with: "&lt;")
        .replacingOccurrences(of: ">", with: "&gt;")
    return "<html><body><p>\(escaped)</p></body></html>"
}

// 14. Describe a battery level: "unknown" for a negative level (as in the
// Simulator), otherwise a whole percentage such as "42%". (Lesson 174)
func batteryText(level: Float) -> String {
    level < 0 ? "unknown" : "\(Int((level * 100).rounded()))%"
}

// 15. Should the app cut back on work? Yes when the thermal state is
// serious or critical. (Lesson 174)
func shouldSlowDown(_ state: ProcessInfo.ThermalState) -> Bool {
    state == .serious || state == .critical
}

// 16. Make an utterance of the text, with the rate kept between
// AVSpeechUtteranceMinimumSpeechRate and AVSpeechUtteranceMaximumSpeechRate.
// (Lesson 175)
func utterance(_ text: String, rate: Float) -> AVSpeechUtterance {
    let utterance = AVSpeechUtterance(string: text)
    utterance.rate = min(max(rate, AVSpeechUtteranceMinimumSpeechRate), AVSpeechUtteranceMaximumSpeechRate)
    return utterance
}

// 17. Keep only the file names whose extension is a kind of text. Use
// UTType(filenameExtension:). (Lesson 176)
func textFiles(_ names: [String]) -> [String] {
    names.filter { name in
        let ext = (name as NSString).pathExtension
        return UTType(filenameExtension: ext)?.conforms(to: .text) ?? false
    }
}

// 18. Describe a picked file: its name and size, such as "notes.txt, 2 kB".
// Format the size with .byteCount(style: .file). (Lesson 176)
func fileSummary(name: String, bytes: Int64) -> String {
    "\(name), \(bytes.formatted(.byteCount(style: .file)))"
}
