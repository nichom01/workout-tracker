import SwiftUI

struct NewExerciseView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var viewModel: WorkoutViewModel
    let workout: Workout
    @State private var selectedExercise = "Bench Press"
    @AppStorage("exerciseOptions") private var exerciseOptionsData: Data = try! JSONEncoder().encode(["Bench Press", "Shoulder Press", "Leg Press"])
    @State private var exerciseOptions: [String] = []
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Exercise Details")) {
                    Picker("Exercise", selection: $selectedExercise) {
                        ForEach(exerciseOptions, id: \.self) { exercise in
                            Text(exercise).tag(exercise)
                        }
                    }
                }
            }
            .navigationTitle("New Exercise")
            .navigationBarItems(
                leading: Button("Cancel") {
                    dismiss()
                },
                trailing: Button("Add") {
                    viewModel.addExercise(to: workout, name: selectedExercise)
                    dismiss()
                }
            )
            .onAppear {
                if let decoded = try? JSONDecoder().decode([String].self, from: exerciseOptionsData) {
                    exerciseOptions = decoded
                    if !exerciseOptions.isEmpty {
                        selectedExercise = exerciseOptions[0]
                    }
                }
            }
        }
    }
} 