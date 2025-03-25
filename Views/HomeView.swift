import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Header
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Welcome to")
                            .font(.title2)
                            .foregroundColor(.secondary)
                        Text("Workout Tracker")
                            .font(.system(size: 36, weight: .bold))
                            .foregroundColor(.white)
                    }
                    .padding(.bottom, 20)
                    
                    // App Description
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Track your fitness journey with ease")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        VStack(alignment: .leading, spacing: 12) {
                            FeatureRow(icon: "dumbbell.fill", title: "Create Workouts", description: "Design custom workouts with exercises and sets")
                            FeatureRow(icon: "checkmark.circle.fill", title: "Track Progress", description: "Monitor your sets, reps, and weights")
                            FeatureRow(icon: "chart.bar.fill", title: "View Statistics", description: "Analyze your performance over time")
                            FeatureRow(icon: "clock.fill", title: "Workout History", description: "Access your completed workouts")
                            FeatureRow(icon: "gearshape.fill", title: "Customize", description: "Manage exercise options and app settings")
                        }
                    }
                    .padding()
                    .background(Color(white: 0.1))
                    .cornerRadius(15)
                }
                .padding()
            }
            .navigationTitle("Home")
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.purple)
                .frame(width: 30)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(.white)
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
    }
} 