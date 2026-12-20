import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            FixturesView()
                .tabItem {
                    Label("Jadwal", systemImage: "calendar.badge.clock")
                }

            StandingsView()
                .tabItem {
                    Label("Klasemen", systemImage: "list.number")
                }

            NewsView()
                .tabItem {
                    Label("Berita", systemImage: "newspaper.fill")
                }
        }
        .preferredColorScheme(.dark)
    }
}
