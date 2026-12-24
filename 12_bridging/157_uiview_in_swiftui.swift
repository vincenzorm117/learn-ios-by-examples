// 157: UIViewRepresentable: a UIKit view in SwiftUI
//
// Some views exist only in UIKit, or have options SwiftUI doesn't offer. To
// use one, write a struct that conforms to UIViewRepresentable. SwiftUI calls
// makeUIView once, to create the view, and updateUIView whenever the
// struct's properties change, so you copy SwiftUI's state onto the UIKit
// view there. Here an MKMapView follows a SwiftUI picker.
//
// Run: ./run 157

import MapKit
import SwiftUI

struct City: Hashable {
    let name: String
    let latitude: Double
    let longitude: Double
}

let cities = [
    City(name: "London", latitude: 51.5074, longitude: -0.1278),
    City(name: "Paris", latitude: 48.8566, longitude: 2.3522),
    City(name: "Tokyo", latitude: 35.6762, longitude: 139.6503),
    City(name: "Sydney", latitude: -33.8688, longitude: 151.2093),
]

struct MapView: UIViewRepresentable {
    // Plain properties: SwiftUI makes a new MapView struct each time they
    // change, then calls updateUIView with the same old MKMapView.
    var city: City
    var showsTraffic: Bool

    func makeUIView(context: Context) -> MKMapView {
        print("makeUIView") // once
        let map = MKMapView()
        map.pointOfInterestFilter = .excludingAll // a UIKit-only option
        return map
    }

    func updateUIView(_ map: MKMapView, context: Context) {
        print("updateUIView: \(city.name), traffic \(showsTraffic)") // after every change
        map.showsTraffic = showsTraffic
        let center = CLLocationCoordinate2D(latitude: city.latitude, longitude: city.longitude)
        let region = MKCoordinateRegion(center: center, latitudinalMeters: 20_000, longitudinalMeters: 20_000)
        // Animate only when the map is already on screen.
        map.setRegion(region, animated: map.window != nil)
    }
}

public struct Lesson: View {
    public init() {}

    @State private var city = cities[0]
    @State private var showsTraffic = false

    public var body: some View {
        VStack(spacing: 0) {
            // A representable is a View like any other: frames, padding and
            // overlays all work on it.
            MapView(city: city, showsTraffic: showsTraffic)
                .ignoresSafeArea(edges: .top)
            VStack {
                Picker("City", selection: $city) {
                    ForEach(cities, id: \.self) { Text($0.name) }
                }
                .pickerStyle(.segmented)
                Toggle("Show traffic", isOn: $showsTraffic)
            }
            .padding()
        }
    }
}

// SwiftUI's own Map (lesson 166) covers most needs today. Reach for
// MKMapView when you need something only it has, or already have UIKit map
// code. With no network, the map shows an empty grid instead of tiles.

#Preview {
    Lesson()
}

// TRY IT: add a Stepper for the zoom (the meters across) and pass it into
// MapView as a third property.
