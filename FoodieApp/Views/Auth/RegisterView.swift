import SwiftUI

struct RegisterView: View {
    @StateObject var viewModel = AuthViewModel()

    var body: some View {
        VStack {
            TextField("Name", text: $viewModel.name)
            TextField("Email", text: $viewModel.email)
            SecureField("Password", text: $viewModel.password)
            Button("Register", action: viewModel.register)
        }
    }
}
