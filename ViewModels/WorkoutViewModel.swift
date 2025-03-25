import SwiftUI

class WorkoutViewModel: ObservableObject {
    @Published var workouts: [Workout] = [] {
        didSet {
            saveWorkouts()
        }
    }
    
    private let workoutsKey = "savedWorkouts"
    
    init() {
        loadWorkouts()
    }
    
    private func saveWorkouts() {
        if let encoded = try? JSONEncoder().encode(workouts) {
            UserDefaults.standard.set(encoded, forKey: workoutsKey)
        }
    }
    
    private func loadWorkouts() {
        if let data = UserDefaults.standard.data(forKey: workoutsKey),
           let decoded = try? JSONDecoder().decode([Workout].self, from: data) {
            workouts = decoded
        }
    }
    
    // Get exercise history data for the graph
    func getExerciseHistory(exerciseName: String) -> [(date: Date, weight: Double)] {
        var history: [(date: Date, weight: Double)] = []
        
        // Get all completed workouts sorted by date
        let relevantWorkouts = workouts
            .filter { workout in
                workout.exercises.contains { $0.name == exerciseName && $0.sets.contains { $0.completed } }
            }
            .sorted { $0.date < $1.date }
        
        // For each workout, get the highest weight from completed sets
        for workout in relevantWorkouts {
            if let exercise = workout.exercises.first(where: { $0.name == exerciseName }) {
                let completedSets = exercise.sets.filter { $0.completed }
                if let maxWeight = completedSets.map({ $0.weight }).max() {
                    history.append((date: workout.date, weight: maxWeight))
                }
            }
        }
        
        return history
    }
    
    var completedWorkouts: [Workout] {
        workouts.filter { workout in
            !workout.exercises.isEmpty && workout.exercises.allSatisfy { exercise in
                !exercise.sets.isEmpty && exercise.sets.allSatisfy { $0.completed }
            }
        }
    }
    
    var incompleteWorkouts: [Workout] {
        workouts.filter { workout in
            workout.exercises.isEmpty || workout.exercises.contains { exercise in
                exercise.sets.isEmpty || exercise.sets.contains { !$0.completed }
            }
        }
    }
    
    func isWorkoutCompleted(_ workout: Workout) -> Bool {
        !workout.exercises.isEmpty && workout.exercises.allSatisfy { exercise in
            !exercise.sets.isEmpty && exercise.sets.allSatisfy { $0.completed }
        }
    }
    
    func addWorkout(_ workout: Workout) {
        workouts.append(workout)
    }
    
    func deleteWorkout(_ workout: Workout) {
        workouts.removeAll { $0.id == workout.id }
    }
    
    func updateWorkout(_ workout: Workout) {
        if let index = workouts.firstIndex(where: { $0.id == workout.id }) {
            workouts[index] = workout
        }
    }
    
    func addSet(to exercise: Exercise, in workout: Workout, set: WorkoutSet) {
        if let workoutIndex = workouts.firstIndex(where: { $0.id == workout.id }),
           let exerciseIndex = workouts[workoutIndex].exercises.firstIndex(where: { $0.id == exercise.id }) {
            workouts[workoutIndex].exercises[exerciseIndex].sets.append(set)
            objectWillChange.send()
        }
    }
    
    func toggleSetCompletion(workoutId: UUID, exerciseId: UUID, setId: UUID) -> Bool {
        if let workoutIndex = workouts.firstIndex(where: { $0.id == workoutId }),
           let exerciseIndex = workouts[workoutIndex].exercises.firstIndex(where: { $0.id == exerciseId }),
           let setIndex = workouts[workoutIndex].exercises[exerciseIndex].sets.firstIndex(where: { $0.id == setId }) {
            workouts[workoutIndex].exercises[exerciseIndex].sets[setIndex].completed.toggle()
            objectWillChange.send()
            
            // Return true if this made the workout complete
            return isWorkoutCompleted(workouts[workoutIndex])
        }
        return false
    }
    
    func addExercise(to workout: Workout, name: String) {
        if let index = workouts.firstIndex(where: { $0.id == workout.id }) {
            let newExercise = Exercise(name: name)
            workouts[index].exercises.append(newExercise)
            objectWillChange.send()
        }
    }
} 