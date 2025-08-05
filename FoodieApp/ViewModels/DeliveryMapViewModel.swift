import SwiftUI
import MapKit
import CoreLocation


class DeliveryMapViewModel: NSObject, ObservableObject {
    @Published var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )

    @Published var annotations: [DeliveryPoint] = []

    private var deliveryLocationIndex = 0
    private var timer: Timer?

    // Simulated route (e.g., from restaurant to customer)
    private let deliveryRoute = [
        CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194), // Start
        CLLocationCoordinate2D(latitude: 37.7799, longitude: -122.4294),
        CLLocationCoordinate2D(latitude: 37.7849, longitude: -122.4394), // End
    ]

    func simulateOrderMovement() {
        annotations = [DeliveryPoint(coordinate: deliveryRoute[deliveryLocationIndex])]
        region.center = deliveryRoute[deliveryLocationIndex]

        timer = Timer.scheduledTimer(withTimeInterval: 3.0, repeats: true) { _ in
            self.deliveryLocationIndex += 1
            if self.deliveryLocationIndex < self.deliveryRoute.count {
                let newLocation = self.deliveryRoute[self.deliveryLocationIndex]
                self.annotations = [DeliveryPoint(coordinate: newLocation)]
                self.region.center = newLocation
            } else {
                self.timer?.invalidate()
            }
        }
    }
}

struct DeliveryPoint: Identifiable {
    let id = UUID()
    let coordinate: CLLocationCoordinate2D
}
