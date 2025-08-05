import SwiftUI

class ProfileViewModel: ObservableObject {
    @Published var user: User? = nil
}
