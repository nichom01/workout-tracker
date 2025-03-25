import SwiftUI

struct HistoryView: View {
    @EnvironmentObject var viewModel: WorkoutViewModel
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.completedWorkouts) { workout in
                    NavigationLink(destination: WorkoutDetailView(workout: workout)) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text(workout.name)
                                .font(.headline)
                            
                            HStack {
                                Text(workout.date, style: .date)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                
                                Spacer()
                                
                                Label("\(workout.exercises.reduce(0) { $0 + $1.sets.count }) sets", systemImage: "checkmark.circle.fill")
                                    .font(.subheadline)
                                    .foregroundColor(.green)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("History")
            .overlay {
                if viewModel.completedWorkouts.isEmpty {
                    ContentUnavailableView(
                        "No Completed Workouts",
                        systemImage: "checkmark.circle",
                        description: Text("Complete workouts will appear here")
                    )
                }
            }
        }
    }
} 