import SwiftUI

struct NewWorkoutView: View {
    @EnvironmentObject var viewModel: WorkoutViewModel
    @Environment(\.dismiss) var dismiss
    @State private var workoutName = ""
    @State private var workoutDate = Date()
    @State private var notes = ""
    
    var body: some View {
        Form {
            Section(header: Text("Workout Details")) {
                TextField("Workout Name", text: $workoutName)
                    .textInputAutocapitalization(.words)
                
                DatePicker("Date", selection: $workoutDate, displayedComponents: [.date])
                
                TextField("Notes (Optional)", text: $notes, axis: .vertical)
                    .lineLimit(3, reservesSpace: true)
            }
            
            if !workoutName.isEmpty {
                Section {
                    Button(action: {
                        let newWorkout = Workout(name: workoutName, date: workoutDate)
                        viewModel.addWorkout(newWorkout)
                        dismiss()
                    }) {
                        HStack {
                            Spacer()
                            Image(systemName: "plus.circle.fill")
                            Text("Create Workout")
                            Spacer()
                        }
                    }
                    .listRowBackground(Color.purple)
                    .foregroundColor(.white)
                    .font(.headline)
                }
            }
        }
        .scrollDismissesKeyboard(.interactively)
        .navigationTitle("New Workout")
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