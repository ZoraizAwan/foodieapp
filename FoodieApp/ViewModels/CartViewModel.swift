import SwiftUI

class CartViewModel: ObservableObject {
    @Published var items: [MenuItem] = []

    var total: Double {
        items.reduce(0) { $0 + $1.price }
    }

    func addItem(_ item: MenuItem) {
        items.append(item)
    }
}
