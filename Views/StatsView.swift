import SwiftUI
import Charts

struct StatsView: View {
    @State private var selectedExercise = "Bench Press"
    @AppStorage("exerciseOptions") private var exerciseOptionsData: Data = try! JSONEncoder().encode(["Bench Press", "Shoulder Press", "Leg Press"])
    @State private var exerciseOptions: [String] = []
    @EnvironmentObject var viewModel: WorkoutViewModel
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Exercise Picker
                    Picker("Select Exercise", selection: $selectedExercise) {
                        ForEach(exerciseOptions, id: \.self) { exercise in
                            Text(exercise).tag(exercise)
                        }
                    }
                    .pickerStyle(.menu)
                    .padding(.horizontal)
                    
                    // Weight Progress Chart
                    VStack(alignment: .leading, spacing: 8) {
                        Text("\(selectedExercise) Progress")
                            .font(.headline)
                            .padding(.leading)
                        
                        let historyData = viewModel.getExerciseHistory(exerciseName: selectedExercise)
                        
                        if historyData.isEmpty {
                            VStack(spacing: 12) {
                                Image(systemName: "chart.line.uptrend.xyaxis")
                                    .font(.system(size: 40))
                                    .foregroundColor(.secondary)
                                Text("No data available")
                                    .foregroundColor(.secondary)
                                Text("Complete some sets to see your progress")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            .frame(height: 200)
                            .frame(maxWidth: .infinity)
                        } else {
                            Chart {
                                ForEach(historyData, id: \.date) { item in
                                    LineMark(
                                        x: .value("Date", item.date),
                                        y: .value("Weight", item.weight)
                                    )
                                    .foregroundStyle(.purple.gradient)
                                    
                                    AreaMark(
                                        x: .value("Date", item.date),
                                        y: .value("Weight", item.weight)
                                    )
                                    .foregroundStyle(.purple.opacity(0.2))
                                    
                                    PointMark(
                                        x: .value("Date", item.date),
                                        y: .value("Weight", item.weight)
                                    )
                                    .foregroundStyle(.purple)
                                }
                            }
                            .frame(height: 200)
                            .chartXAxis {
                                AxisMarks(values: historyData.map { $0.date }) { date in
                                    AxisValueLabel(format: .dateTime.day())
                                }
                            }
                            .chartYAxis {
                                AxisMarks { value in
                                    AxisValueLabel("\(value.as(Double.self)?.formatted() ?? "") kg")
                                }
                            }
                        }
                    }
                    .padding()
                    .background(Color(white: 0.1))
                    .cornerRadius(15)
                    .padding(.horizontal)
                }
                .padding(.top, 20)
            }
            .navigationTitle("Statistics")
            .onAppear {
                if let decoded = try? JSONDecoder().decode([String].self, from: exerciseOptionsData) {
                    exerciseOptions = decoded
                    if !exerciseOptions.isEmpty && !exerciseOptions.contains(selectedExercise) {
                        selectedExercise = exerciseOptions[0]
                    }
                }
            }
        }
    }
} 
