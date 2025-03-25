import SwiftUI

struct SettingsView: View {
    @AppStorage("useMetricSystem") private var useMetricSystem = true
    @AppStorage("enableNotifications") private var enableNotifications = true
    @AppStorage("workoutReminders") private var workoutReminders = true
    @AppStorage("isLoggedIn") private var isLoggedIn = true
    @State private var showingLogoutAlert = false
    @State private var showingExerciseEditor = false
    @AppStorage("exerciseOptions") private var exerciseOptionsData: Data = try! JSONEncoder().encode(["Bench Press", "Shoulder Press", "Leg Press"])
    @State private var exerciseOptions: [String] = []
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            List {
                Section("Units") {
                    Toggle("Use Metric System (kg)", isOn: $useMetricSystem)
                }
                
                Section("Notifications") {
                    Toggle("Enable Notifications", isOn: $enableNotifications)
                    if enableNotifications {
                        Toggle("Workout Reminders", isOn: $workoutReminders)
                    }
                }
                
                Section("Exercises") {
                    ForEach(exerciseOptions, id: \.self) { exercise in
                        Text(exercise)
                    }
                    .onDelete(perform: deleteExercise)
                    
                    Button(action: { showingExerciseEditor = true }) {
                        Label("Add Exercise", systemImage: "plus.circle.fill")
                    }
                }
                
                Section("Account") {
                    Button(action: { showingLogoutAlert = true }) {
                        HStack {
                            Text("Sign Out")
                                .foregroundColor(.red)
                            Spacer()
                            Image(systemName: "arrow.right.square")
                                .foregroundColor(.red)
                        }
                    }
                }
                
                Section("App Info") {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }
                    
                    Link(destination: URL(string: "https://example.com/privacy")!) {
                        HStack {
                            Text("Privacy Policy")
                            Spacer()
                            Image(systemName: "arrow.up.right.square")
                                .foregroundColor(.secondary)
                        }
                    }
                    
                    Link(destination: URL(string: "https://example.com/terms")!) {
                        HStack {
                            Text("Terms of Service")
                            Spacer()
                            Image(systemName: "arrow.up.right.square")
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Settings")
            .alert("Sign Out", isPresented: $showingLogoutAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Sign Out", role: .destructive) {
                    signOut()
                }
            } message: {
                Text("Are you sure you want to sign out?")
            }
            .sheet(isPresented: $showingExerciseEditor) {
                NavigationView {
                    ExerciseEditorView(exerciseOptions: $exerciseOptions)
                }
            }
            .onAppear {
                if let decoded = try? JSONDecoder().decode([String].self, from: exerciseOptionsData) {
                    exerciseOptions = decoded
                }
            }
            .onChange(of: exerciseOptions) { newValue in
                if let encoded = try? JSONEncoder().encode(newValue) {
                    exerciseOptionsData = encoded
                }
            }
        }
    }
    
    private func signOut() {
        // Set logged out state
        isLoggedIn = false
        
        // Dismiss all the way back to root view
        dismiss()
    }
    
    private func deleteExercise(at offsets: IndexSet) {
        exerciseOptions.remove(atOffsets: offsets)
    }
}

struct ExerciseEditorView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var exerciseOptions: [String]
    @State private var newExercise = ""
    
    var body: some View {
        Form {
            Section {
                TextField("Exercise Name", text: $newExercise)
            }
            
            Section {
                Button("Add Exercise") {
                    if !newExercise.isEmpty && !exerciseOptions.contains(newExercise) {
                        exerciseOptions.append(newExercise)
                        newExercise = ""
                    }
                }
                .disabled(newExercise.isEmpty)
            }
        }
        .navigationTitle("Add Exercise")
        .navigationBarItems(trailing: Button("Done") {
            dismiss()
        })
    }
} 