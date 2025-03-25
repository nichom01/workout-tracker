import SwiftUI

struct WorkoutDetailView: View {
    let workout: Workout
    @EnvironmentObject var viewModel: WorkoutViewModel
    @State private var showingNewExerciseSheet = false
    @State private var showingNewSetSheet = false
    @State private var selectedExercise: Exercise?
    @State private var isSheetReady = false
    @Environment(\.dismiss) private var dismiss
    @State private var showingCompletionMessage = false
    
    var allSetsCompleted: Bool {
        viewModel.isWorkoutCompleted(workout)
    }
    
    func isExerciseCompleted(_ exercise: Exercise) -> Bool {
        !exercise.sets.isEmpty && exercise.sets.allSatisfy { $0.completed }
    }
    
    var body: some View {
        List {
            ForEach(workout.exercises) { exercise in
                Section(header: 
                    HStack {
                        Text(exercise.name)
                        Spacer()
                        if isExerciseCompleted(exercise) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.green)
                                .font(.subheadline)
                        }
                    }
                ) {
                    ForEach(exercise.sets) { set in
                        SetRowView(set: set, exercise: exercise, workout: workout) { workoutCompleted in
                            if workoutCompleted {
                                showCompletionMessage()
                            }
                        }
                    }
                    if !isExerciseCompleted(exercise) {
                        Button(action: {
                            selectedExercise = exercise
                            showingNewSetSheet = true
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                                isSheetReady = true
                            }
                        }) {
                            Label("Add Set", systemImage: "plus.circle.fill")
                                .foregroundColor(.blue)
                        }
                    }
                }
            }
        }
        .navigationTitle(workout.name)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                HStack(spacing: 16) {
                    if allSetsCompleted {
                        Button(action: {
                            showCompletionMessage()
                        }) {
                            Text("Complete Workout")
                                .fontWeight(.semibold)
                                .foregroundColor(.green)
                        }
                    }
                    Button(action: { showingNewExerciseSheet = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
        }
        .sheet(isPresented: $showingNewExerciseSheet) {
            NavigationView {
                NewExerciseView(workout: workout)
            }
        }
        .sheet(isPresented: $showingNewSetSheet, onDismiss: {
            selectedExercise = nil
            isSheetReady = false
        }) {
            NavigationView {
                Group {
                    if isSheetReady, let exercise = selectedExercise {
                        NewSetView(workout: workout, exercise: exercise)
                    } else {
                        ProgressView()
                    }
                }
            }
            .presentationDetents([.medium])
            .presentationDragIndicator(.visible)
        }
        .alert("Workout Completed! 🎉", isPresented: $showingCompletionMessage) {
            Button("OK") {
                dismiss()
            }
        } message: {
            Text("Great job! This workout has been moved to your History.")
        }
    }
    
    private func showCompletionMessage() {
        showingCompletionMessage = true
    }
}

struct SetRowView: View {
    let set: WorkoutSet
    let exercise: Exercise
    let workout: Workout
    let onSetComplete: (Bool) -> Void
    @EnvironmentObject var viewModel: WorkoutViewModel
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text("\(set.reps) reps")
                Text("\(String(format: "%.1f", set.weight)) kg")
                    .foregroundColor(.secondary)
            }
            Spacer()
            Button(action: {
                withAnimation {
                    let workoutCompleted = viewModel.toggleSetCompletion(workoutId: workout.id, exerciseId: exercise.id, setId: set.id)
                    if workoutCompleted {
                        // Small delay to allow UI to update
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                            onSetComplete(true)
                        }
                    }
                }
            }) {
                Image(systemName: set.completed ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(set.completed ? .green : .gray)
            }
        }
    }
} 