// 165: Location
//
// CLLocationUpdate.liveUpdates() is an async sequence of location updates:
// loop over it in a task, and stop by cancelling the task. The first time,
// it asks the user for permission with the app's
// NSLocationWhenInUseUsageDescription text. Each update also says when
// permission is denied. The Simulator has no GPS; give it a place with
// `xcrun simctl location <device> set 48.8584,2.2945` (or Features > Location).
//
// Run: ./run 165

import CoreLocation
import SwiftUI

public struct Lesson: View {
    public init() {}

    @State private var isRunning = false
    @State private var location: CLLocation?
    @State private var status = "Not started"
    @State private var count = 0

    public var body: some View {
        Form {
            Section("Where you are") {
                if let location {
                    LabeledContent("Latitude", value: location.coordinate.latitude, format: .number.precision(.fractionLength(5)))
                    LabeledContent("Longitude", value: location.coordinate.longitude, format: .number.precision(.fractionLength(5)))
                    LabeledContent("Accuracy", value: "\(Int(location.horizontalAccuracy)) m")
                    LabeledContent("Updates", value: count, format: .number)
                } else {
                    Text("No location yet").foregroundStyle(.secondary)
                }
            }
            Section {
                Toggle("Live updates", isOn: $isRunning)
                LabeledContent("Status", value: status)
            } footer: {
                Text("The Simulator has no GPS. Pick a place in Features > Location, or run: xcrun simctl location <device> set 48.8584,2.2945")
            }
        }
        // While isRunning is true, this task loops over the updates. Setting
        // it to false changes the id, which cancels the task and ends the loop.
        .task(id: isRunning) {
            guard isRunning else { return }
            status = "Waiting..."
            do {
                for try await update in CLLocationUpdate.liveUpdates() {
                    if update.authorizationDenied {
                        status = "Permission denied: see Settings"
                    } else if update.authorizationRequestInProgress {
                        status = "Asking for permission"
                    } else if let newLocation = update.location {
                        location = newLocation
                        count += 1
                        status = update.stationary ? "Not moving" : "Updating"
                        print("update \(count): \(newLocation.coordinate.latitude), \(newLocation.coordinate.longitude)")
                    }
                }
            } catch {
                status = "Error: \(error.localizedDescription)"
            }
        }
    }
}

// The older way is CLLocationManager with a delegate:
//
//     let manager = CLLocationManager()
//     manager.delegate = self
//     manager.requestWhenInUseAuthorization()
//     manager.startUpdatingLocation()
//     // then locationManager(_:didUpdateLocations:) is called
//
// manager.authorizationStatus tells you whether you may ask at all
// (.notDetermined), and whether the answer was yes or no.

// TRY IT: in the Simulator, choose Features > Location > City Run, and watch
// the updates arrive.
