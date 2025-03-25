import SwiftUI

struct WorkoutDetailView: View {
    let workout: Workout
    @ObservedObject var viewModel: WorkoutViewModel
    
    var body: some View {
        List {
            Section(header: Text("Workout Info")) {
                Text("Date: \(workout.date, style: .date)")
                Text("Exercise count: \(workout.exercises.count)")
            }
            
            Section(header: Text("Exercises")) {
                ForEach(workout.exercises) { exercise in
                    VStack(alignment: .leading) {
                        Text(exercise.name)
                            .font(.headline)
                        ForEach(exercise.sets) { set in
                            Text("\(set.reps) reps at \(set.weight, specifier: "%.1f") kg")
                                .font(.subheadline)
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
        }
        .navigationTitle(workout.name)
    }
}