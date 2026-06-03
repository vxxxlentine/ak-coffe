import SwiftUI
import Combine

@main
struct coffe_mainApp: App {
    @StateObject var cart = CartManager()
    
    var body: some Scene {
        WindowGroup {
            WelcomeView()
                .environmentObject(cart)
        }
    }
}
