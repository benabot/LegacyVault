import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            NavigationStack {
                HomeView()
            }
            .tabItem {
                Label("Accueil", systemImage: "house")
            }

            NavigationStack {
                EntryListView()
            }
            .tabItem {
                Label("Entrées", systemImage: "list.bullet")
            }

            NavigationStack {
                EmergencyView()
            }
            .tabItem {
                Label("Urgence", systemImage: "cross.case")
            }

            NavigationStack {
                SettingsSecurityView()
            }
            .tabItem {
                Label("Réglages", systemImage: "gearshape")
            }
        }
        .tint(.indigo)
    }
}
