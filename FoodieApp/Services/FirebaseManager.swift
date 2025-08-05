import Foundation
import FirebaseAuth
import FirebaseFirestore

class FirebaseManager {
    static let shared = FirebaseManager()

    private let auth = Auth.auth()
    private let db = Firestore.firestore()

    func login(email: String, password: String, completion: @escaping (Result<User, Error>) -> Void) {
        auth.signIn(withEmail: email, password: password) { result, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let firebaseUser = result?.user else {
                completion(.failure(NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: "User not found."])))
                return
            }

            // Fetch user data from Firestore
            self.db.collection("users").document(firebaseUser.uid).getDocument { snapshot, error in
                if let error = error {
                    completion(.failure(error))
                    return
                }

                if let data = snapshot?.data() {
                    do {
                        let jsonData = try JSONSerialization.data(withJSONObject: data)
                        let user = try JSONDecoder().decode(User.self, from: jsonData)
                        completion(.success(user))
                    } catch {
                        completion(.failure(error))
                    }
                } else {
                    completion(.failure(NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: "User data not found."])))
                }
            }
        }
    }

    func register(email: String, password: String, name: String, completion: @escaping (Result<User, Error>) -> Void) {
        auth.createUser(withEmail: email, password: password) { result, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let firebaseUser = result?.user else {
                completion(.failure(NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: "User creation failed."])))
                return
            }

            // Create a new instance of your custom User model
            let newUser = User(
                id: firebaseUser.uid,
                name: name,
                email: email,
                address: nil
            )

            // Save user data to Firestore
            do {
                let data = try Firestore.Encoder().encode(newUser)
                self.db.collection("users").document(firebaseUser.uid).setData(data) { error in
                    if let error = error {
                        completion(.failure(error))
                    } else {
                        completion(.success(newUser))
                    }
                }
            } catch {
                completion(.failure(error))
            }
        }
    }
}
