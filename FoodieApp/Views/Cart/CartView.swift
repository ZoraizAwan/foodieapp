import SwiftUI

struct CartView: View {
    @StateObject var cartVM = CartViewModel()

    var body: some View {
        List(cartVM.items) { item in
            Text(item.name)
        }
        Text("Total: \(cartVM.total, specifier: "%.2f")")
        NavigationLink("Checkout", destination: CheckoutView())
    }
}
