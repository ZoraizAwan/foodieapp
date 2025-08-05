import SwiftUI

struct HomeView: View {
    @StateObject var restaurantVM = RestaurantViewModel()

    var body: some View {
        NavigationView {
            List(restaurantVM.restaurants) { restaurant in
                NavigationLink(destination: RestaurantDetailView(restaurant: restaurant)) {
                    Text(restaurant.name)
                }
            }
        }
    }
}
