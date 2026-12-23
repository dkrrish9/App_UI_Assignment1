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

struct Assignemnt: View {

    @State private var tasks = [
        Task(title: "Complete Swift assignment"),
        Task(title: "Learn SwiftUI"),
        Task(title: "Practice coding"),
        Task(title: "Submit project")
    ]

    @State private var newTask = ""

    var body: some View {

        VStack {

            Text("TASKS TASKS TASKS TASKS")
                .font(.system(size: 35))
                .foregroundColor(.gray)

            Text("You have many things to do")
                .font(.system(size: 10))
                .foregroundColor(.red)

            TextField("Write something", text: $newTask)
                .padding(2)
                .background(Color.gray)

            Button("CLICK HERE") {
                if !newTask.isEmpty {
                    tasks.append(Task(title: newTask))
                    newTask = ""
                }
            }
            .background(Color.red)
            .foregroundColor(.white)

            HStack {
                Text("YOUR TASKS")
                Spacer()
                Text("\(tasks.count)")
            }

            ForEach(tasks) { task in

                HStack {

                    Button(task.isCompleted ? "DONE" : "NOT DONE") {
                        if let index = tasks.firstIndex(where: {
                            $0.id == task.id
                        }) {
                            tasks[index].isCompleted.toggle()
                        }
                    }

                    Text(task.title)
                        .font(.system(size: 12))
                        .foregroundColor(.red)

                    Spacer()

                    Button("DELETE") {
                        tasks.removeAll {
                            $0.id == task.id
                        }
                    }
                    .foregroundColor(.red)
                }
                .padding(2)
                .background(Color.yellow)
            }

            Spacer()

            Button("SUBMIT") {
                print("Submitted")
            }
            .foregroundColor(.white)
            .background(Color.black)

        }
        .padding(3)
        .background(Color.white)
    }
}

#Preview{
    Assignemnt()
}
