import SwiftUI
import MapKit
import CoreLocation

struct OrderTrackingView: View {
    @StateObject private var mapModel = DeliveryMapViewModel()

    var body: some View {
        Map(coordinateRegion: $mapModel.region,
            annotationItems: mapModel.annotations) { place in
            MapPin(coordinate: place.coordinate)
        }
        .edgesIgnoringSafeArea(.all)
        .onAppear {
            mapModel.simulateOrderMovement()
        }
    }
}
