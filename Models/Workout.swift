import Foundation

struct Workout: Identifiable, Codable {
    let id: UUID
    var name: String
    var date: Date
    var exercises: [Exercise]
    
    init(id: UUID = UUID(), name: String, date: Date = Date(), exercises: [Exercise] = []) {
        self.id = id
        self.name = name
        self.date = date
        self.exercises = exercises
    }
}

struct Exercise: Identifiable, Codable {
    let id: UUID
    var name: String
    var sets: [WorkoutSet]
    
    init(id: UUID = UUID(), name: String, sets: [WorkoutSet] = []) {
        self.id = id
        self.name = name
        self.sets = sets
    }
}

struct WorkoutSet: Identifiable, Codable {
    let id: UUID
    var reps: Int
    var weight: Double
    var completed: Bool
    
    init(id: UUID = UUID(), reps: Int, weight: Double, completed: Bool = false) {
        self.id = id
        self.reps = reps
        self.weight = weight
        self.completed = completed
    }
} 