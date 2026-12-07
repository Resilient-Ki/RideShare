import SwiftUI

@main
    struct MyApp: App {
        @State private var store = RideStore()        // ← add this
        
        var body: some Scene {
            WindowGroup {
                PostARideView()
                    .environment(store)               // ← and this
            }
            WindowGroup {
                ContentView()
            }
        }
    }
