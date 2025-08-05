import Foundation
import SwiftUI

class AuthViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var name = ""

    @Published var user: User?
    @Published var errorMessage: String?

    func login() {
        FirebaseManager.shared.login(email: email, password: password) { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let fetchedUser):
                    self.user = fetchedUser
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                }
            }
        }
    }

    func register() {
        FirebaseManager.shared.register(email: email, password: password, name: name) { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let createdUser):
                    self.user = createdUser
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                }
            }
        }
    }
}

