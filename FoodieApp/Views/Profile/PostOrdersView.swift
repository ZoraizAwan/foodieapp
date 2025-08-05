import SwiftUI

struct PastOrdersView: View {
    @StateObject var orderVM = OrderViewModel()

    var body: some View {
        List(orderVM.pastOrders) { order in
            OrderSummaryView(order: order)
        }
    }
}
