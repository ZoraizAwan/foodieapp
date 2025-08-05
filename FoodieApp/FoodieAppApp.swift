//
//  FoodieAppApp.swift
//  FoodieApp
//
//  Created by Zoraiz Awan on 8/4/25.
//

import SwiftUI
import Firebase

@main
struct FoodieAppApp: App {
    init () {
        FirebaseApp.configure()
    }
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
