// 166: Maps
//
// SwiftUI's Map (from MapKit) shows an interactive map. Bind its position to
// a MapCameraPosition to move it from code: a region, a camera with a
// distance and pitch, or .userLocation. When the user drags the map, the
// binding changes too. The map's tiles come from the network, so with no
// connection you see an empty grid.
//
// Run: ./run 166

import MapKit
import SwiftUI

struct City: Identifiable {
    let name: String
    let coordinate: CLLocationCoordinate2D
    var id: String { name }
}

let cities = [
    City(name: "London", coordinate: .init(latitude: 51.5072, longitude: -0.1276)),
    City(name: "Tokyo", coordinate: .init(latitude: 35.6764, longitude: 139.6500)),
    City(name: "Sydney", coordinate: .init(latitude: -33.8568, longitude: 151.2153)),
]

public struct Lesson: View {
    public init() {}

    // A region is a centre and a span in degrees.
    @State private var position = MapCameraPosition.region(MKCoordinateRegion(
        center: cities[0].coordinate,
        span: MKCoordinateSpan(latitudeDelta: 0.2, longitudeDelta: 0.2)
    ))
    @State private var satellite = false

    public var body: some View {
        Map(position: $position)
            .mapStyle(satellite ? .imagery(elevation: .realistic) : .standard(elevation: .realistic))
            .mapControls {
                MapCompass()
                MapScaleView()
            }
            // Print where the camera ended up after each move.
            .onMapCameraChange(frequency: .onEnd) { context in
                let c = context.region.center
                print("camera at \(c.latitude.formatted(.number.precision(.fractionLength(3)))), \(c.longitude.formatted(.number.precision(.fractionLength(3))))")
            }
            .safeAreaInset(edge: .bottom) {
                VStack {
                    HStack {
                        ForEach(cities) { city in
                            Button(city.name) {
                                // A camera looks at a point from a distance (in
                                // metres), tilted by the pitch (in degrees).
                                withAnimation(.easeInOut(duration: 1)) {
                                    position = .camera(MapCamera(centerCoordinate: city.coordinate, distance: 3000, heading: 0, pitch: 60))
                                }
                            }
                        }
                    }
                    Toggle("Satellite", isOn: $satellite).fixedSize()
                }
                .buttonStyle(.bordered)
                .padding()
                .background(.regularMaterial, in: .rect(cornerRadius: 20))
                .padding()
            }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add a button that sets position = .userLocation(fallback: .automatic),
// and set a simulated location as in lesson 165.
