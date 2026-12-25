//Evaluation
//Visual hierarchy and typography
//Spacing and alignment
//Color and contrast
//User interaction and usability
//Functionality preserved
//Creativity and polish
//Code structure

import SwiftUI

struct Task: Identifiable {
    let id = UUID()
    var title: String
    var isCompleted: Bool = false
}

struct ContentView: View {

    @State private var tasks = [
        Task(title: "Complete Swift assignment"),
        Task(title: "Learn SwiftUI"),
        Task(title: "Practice coding"),
        Task(title: "Submit project")
    ]

    @State private var newTask = ""

    var body: some View {

        NavigationStack {
            VStack(spacing: 16) {
                
                Text("Tasks")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.primary)
                    .frame(maxWidth: .infinity, alignment: .center)
                
                Text("You have \(tasks.filter { !$0.isCompleted }.count) things to do")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                HStack(spacing: 10) {
                    TextField("Write something", text: $newTask)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 10)
                        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 10))
                    
                    Button("Add") {
                        if !newTask.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                            tasks.append(Task(title: newTask))
                            newTask = ""
                        }
                    }
                    .buttonStyle(.borderedProminent)
                }
                
                HStack {
                    Text("YOUR TASKS")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text("\(tasks.count)")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)
                }
                
                ScrollView {
                    VStack(spacing: 10) {
                        ForEach(tasks) { task in
                            
                            HStack(spacing: 12) {
                                Button(task.isCompleted ? "DONE" : "NOT DONE") {
                                    if let index = tasks.firstIndex(where: {
                                        $0.id == task.id
                                    }) {
                                        tasks[index].isCompleted.toggle()
                                    }
                                }
                                .buttonStyle(.bordered)
                                .tint(task.isCompleted ? .green : .indigo)
                                
                                Text(task.title)
                                    .font(.body)
                                    .strikethrough(task.isCompleted)
                                    .foregroundStyle(task.isCompleted ? .secondary : .primary)
                                
                                Spacer()
                                
                                Button("DELETE") {
                                    tasks.removeAll {
                                        $0.id == task.id
                                    }
                                }
                                .buttonStyle(.bordered)
                                .tint(.red)
                            }
                            .padding(12)
                            .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 12))
                        }
                    }
                }
                
                Spacer()
                
                Button("SUBMIT") {
                    print("Submitted")
                }
                .buttonStyle(.borderedProminent)
                .frame(maxWidth: .infinity)
                .controlSize(.large)
            }
            .padding(16)
            .background(Color(.systemBackground))
            .navigationTitle("Tasks")
            .navigationBarTitleDisplayMode(.inline) }
    }
}

#Preview {
    ContentView()
}

