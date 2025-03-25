import SwiftUI

struct NewSetView: View {
    let workout: Workout
    let exercise: Exercise
    @EnvironmentObject var viewModel: WorkoutViewModel
    @Environment(\.dismiss) var dismiss
    
    @State private var reps = ""
    @State private var weight = ""
    
    var body: some View {
        Form {
            Section {
                Text("Exercise: \(exercise.name)")
                    .font(.headline)
            }
            
            Section(header: Text("Set Details")) {
                HStack {
                    Text("Reps:")
                    TextField("Enter number of reps", text: $reps)
                        .keyboardType(.numberPad)
                        .multilineTextAlignment(.trailing)
                }
                
                HStack {
                    Text("Weight:")
                    TextField("Enter weight in kg", text: $weight)
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                }
            }
            
            Section {
                Button(action: {
                    if let repsInt = Int(reps),
                       let weightDouble = Double(weight) {
                        let newSet = WorkoutSet(reps: repsInt, weight: weightDouble)
                        viewModel.addSet(to: exercise, in: workout, set: newSet)
                        dismiss()
                    }
                }) {
                    HStack {
                        Spacer()
                        Text("Add Set")
                            .bold()
                        Spacer()
                    }
                }
                .disabled(reps.isEmpty || weight.isEmpty)
            }
        }
        .navigationTitle("New Set")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") {
                    dismiss()
                }
            }
        }
    }
} 