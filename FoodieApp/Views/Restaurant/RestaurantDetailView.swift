import SwiftUI

import SwiftUI
struct RestaurantDetailView: View {
    var restaurant: Restaurant
    @StateObject var cartVM = CartViewModel()

    var body: some View {
        List(restaurant.menu) { item in
            MenuItemRow(item: item, onAdd: {
                cartVM.addItem(item)
            })
        }
    }
}
