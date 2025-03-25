import SwiftUI

struct WorkoutListView: View {
    @EnvironmentObject var viewModel: WorkoutViewModel
    @State private var showingAddWorkout = false
    @State private var buttonScale = 1.0
    @State private var workoutToDelete: Workout? = nil
    @State private var showingDeleteConfirmation = false
    
    let suggestedWorkouts = [
        ("Full Body Workout", "dumbbell.fill"),
        ("Upper Body Focus", "figure.arms.open"),
        ("Lower Body Power", "figure.run")
    ]
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.workouts.isEmpty {
                    VStack(spacing: 24) {
                        Spacer()
                        
                        ContentUnavailableView {
                            Label("No Workouts Yet", systemImage: "dumbbell.fill")
                                .font(.title2.bold())
                        } description: {
                            Text("Start your fitness journey by creating your first workout plan")
                                .multilineTextAlignment(.center)
                                .foregroundStyle(.secondary)
                        } actions: {
                            VStack(spacing: 20) {
                                Button(action: {
                                    withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                                        buttonScale = 0.9
                                    }
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                                        withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                                            buttonScale = 1.0
                                        }
                                        showingAddWorkout = true
                                    }
                                }) {
                                    HStack(spacing: 8) {
                                        Image(systemName: "plus.circle.fill")
                                        Text("Create Workout")
                                    }
                                    .font(.headline)
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 24)
                                    .padding(.vertical, 12)
                                    .background(Color.purple.gradient)
                                    .clipShape(Capsule())
                                    .shadow(color: .purple.opacity(0.3), radius: 8, x: 0, y: 4)
                                }
                                .scaleEffect(buttonScale)
                                
                                VStack(spacing: 16) {
                                    Text("Or try a template")
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                    
                                    ForEach(suggestedWorkouts, id: \.0) { workout, icon in
                                        Button(action: {
                                            showingAddWorkout = true
                                        }) {
                                            HStack {
                                                Image(systemName: icon)
                                                    .foregroundColor(.purple)
                                                Text(workout)
                                                    .foregroundColor(.primary)
                                                Spacer()
                                                Image(systemName: "chevron.right")
                                                    .foregroundColor(.secondary)
                                            }
                                            .padding()
                                            .background(Color(UIColor.systemBackground))
                                            .cornerRadius(12)
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 12)
                                                    .stroke(Color.purple.opacity(0.2), lineWidth: 1)
                                            )
                                        }
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                        
                        Spacer()
                    }
                    .padding()
                } else {
                    List {
                        ForEach(viewModel.incompleteWorkouts) { workout in
                            NavigationLink(destination: WorkoutDetailView(workout: workout)) {
                                WorkoutRowView(workout: workout)
                            }
                            .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                                Button(role: .destructive) {
                                    workoutToDelete = workout
                                    showingDeleteConfirmation = true
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                        }
                    }
                    .listStyle(.plain)
                    .overlay {
                        if viewModel.incompleteWorkouts.isEmpty {
                            ContentUnavailableView(
                                "No Active Workouts",
                                systemImage: "figure.run",
                                description: Text("All your workouts are completed. Create a new workout to get started!")
                            )
                        }
                    }
                }
            }
            .navigationTitle("Workouts")
            .toolbar {
                if !viewModel.workouts.isEmpty {
                    Button(action: { showingAddWorkout = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .confirmationDialog(
                "Delete Workout",
                isPresented: $showingDeleteConfirmation,
                presenting: workoutToDelete
            ) { workout in
                Button("Delete '\(workout.name)'", role: .destructive) {
                    withAnimation {
                        viewModel.deleteWorkout(workout)
                    }
                }
            } message: { workout in
                Text("Are you sure you want to delete '\(workout.name)'? This action cannot be undone.")
            }
        }
        .sheet(isPresented: $showingAddWorkout) {
            NavigationStack {
                NewWorkoutView()
            }
        }
    }
} 