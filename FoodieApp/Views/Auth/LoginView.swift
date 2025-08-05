import SwiftUI

struct LoginView: View {
    @StateObject var viewModel = AuthViewModel()

    var body: some View {
        VStack {
            TextField("Email", text: $viewModel.email)
            SecureField("Password", text: $viewModel.password)
            Button("Login", action: viewModel.login)
            NavigationLink("Register", destination: RegisterView())
        }
    }
}

