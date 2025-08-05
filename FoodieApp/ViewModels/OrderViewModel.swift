import SwiftUI

class OrderViewModel: ObservableObject {
    @Published var pastOrders: [Order] = []
}
