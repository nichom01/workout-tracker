import SwiftUI

struct MainTabView: View {
    @StateObject private var viewModel = WorkoutViewModel()
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)
            
            WorkoutListView()
                .environmentObject(viewModel)
                .tabItem {
                    Label("Workouts", systemImage: "dumbbell.fill")
                }
                .tag(1)
            
            HistoryView()
                .environmentObject(viewModel)
                .tabItem {
                    Label("History", systemImage: "clock.fill")
                }
                .tag(2)
            
            StatsView()
                .environmentObject(viewModel)
                .tabItem {
                    Label("Stats", systemImage: "chart.bar.fill")
                }
                .tag(3)
            
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .tag(4)
        }
        .accentColor(.purple)
        .preferredColorScheme(.dark)
    }
}
