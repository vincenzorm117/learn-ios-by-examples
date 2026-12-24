// 167: Map markers and annotations
//
// Inside a Map's content you list what to draw on it. A Marker is the
// standard balloon, with a title, a symbol and a tint. An Annotation shows any
// SwiftUI view you like at a coordinate. With selection, tapping a marker sets
// a binding. A position of .automatic frames everything on the map.
//
// Run: ./run 167

import MapKit
import SwiftUI

struct Place: Identifiable, Hashable {
    let name: String
    let symbol: String
    let latitude: Double
    let longitude: Double
    var id: String { name }
    var coordinate: CLLocationCoordinate2D { .init(latitude: latitude, longitude: longitude) }
}

let places = [
    Place(name: "Golden Gate Bridge", symbol: "car", latitude: 37.8199, longitude: -122.4783),
    Place(name: "Ferry Building", symbol: "ferry", latitude: 37.7955, longitude: -122.3937),
    Place(name: "Twin Peaks", symbol: "mountain.2", latitude: 37.7544, longitude: -122.4477),
]

public struct Lesson: View {
    public init() {}

    // .automatic: frame all the content, whatever it is.
    @State private var position: MapCameraPosition = .automatic
    @State private var selected: String?

    public var body: some View {
        Map(position: $position, selection: $selected) {
            ForEach(places) { place in
                // tag() is what selection reports when this marker is tapped.
                Marker(place.name, systemImage: place.symbol, coordinate: place.coordinate)
                    .tint(.orange)
                    .tag(place.id)
            }
            // An Annotation draws your own view. The anchor says which point
            // of the view sits on the coordinate.
            Annotation("Coffee", coordinate: .init(latitude: 37.7764, longitude: -122.4241), anchor: .bottom) {
                Image(systemName: "cup.and.saucer.fill")
                    .padding(8)
                    .background(.brown, in: .circle)
                    .foregroundStyle(.white)
            }
            // The blue dot, when the app may use the location (lesson 165).
            UserAnnotation()
        }
        .onChange(of: selected) { _, name in
            print("selected: \(name ?? "nothing")")
        }
        .safeAreaInset(edge: .bottom) {
            Text(selected.map { "Selected: \($0)" } ?? "Tap a marker")
                .font(.headline)
                .padding()
                .frame(maxWidth: .infinity)
                .background(.regularMaterial, in: .rect(cornerRadius: 16))
                .padding()
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: when a place is selected, move the camera to it with a MapCamera,
// as in lesson 166.
