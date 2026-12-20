import SwiftUI

@main
struct MUTrackerApp: App {
    @StateObject private var store = DataStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
                .preferredColorScheme(.dark)
                .tint(Color(red: 0.855, green: 0.161, blue: 0.110))
        }
    }
}
