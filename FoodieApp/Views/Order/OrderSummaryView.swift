import SwiftUI

struct OrderSummaryView: View {
    var order: Order

    var body: some View {
        VStack {
            ForEach(order.items) { item in
                Text(item.name)
            }
            Text("Total: \(order.totalPrice, specifier: "%.2f")")
        }
    }
}
