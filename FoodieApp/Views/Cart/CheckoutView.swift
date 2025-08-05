import SwiftUI

struct CheckoutView: View {
    @StateObject var paymentManager = PaymentManager()
    @EnvironmentObject var cartVM: CartViewModel

    var body: some View {
        Button("Pay with Stripe") {
            paymentManager.checkout(amount: cartVM.total)
        }
    }
}
