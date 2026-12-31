//
//  Fixed_LCI2026032.swift
//  App_UI_Assignment1
//
//  Name: Granth Dadhich
//  Enrollment Number: LCI2026032
//  Screenshots (Before & After): https://docs.google.com/document/d/14P3MNCgJK2KLgDlOuzr_T2pbPyriJm06VMDCEZhkjGI/edit?usp=sharing
//

import SwiftUI



struct TodoItem: Identifiable {
    let id = UUID()
    var title: String
    var priority: Priority
    var isCompleted: Bool = false
}

enum Priority: String, CaseIterable, Identifiable {
    case low = "Low"
    case medium = "Medium"
    case high = "High"

    var id: String { rawValue }

    var color: Color {
        switch self {
        case .low: return Color(hex: 0x70C99B)
        case .medium: return Color(hex: 0xE6B66D)
        case .high: return Color(hex: 0xE78383)
        }
    }
}

enum TaskFilter: String, CaseIterable, Identifiable {
    case all = "All"
    case active = "Active"
    case completed = "Done"

    var id: String { rawValue }
}



struct ContentView: View {

    @State private var tasks: [TodoItem] = [
        TodoItem(title: "Complete DSA sheet", priority: .low),
        TodoItem(title: "Build MediConnect UI", priority: .medium),
        TodoItem(title: "Prepare for Java exam", priority: .high),
        TodoItem(title: "Contribute to Open Source", priority: .low)
    ]

    @State private var newTask = ""
    @State private var selectedPriority: Priority = .medium
    @State private var selectedFilter: TaskFilter = .all
    @State private var isPrinted = false

    private var completedCount: Int {
        tasks.filter { $0.isCompleted }.count
    }

    private var progress: Double {
        guard !tasks.isEmpty else { return 0 }
        return Double(completedCount) / Double(tasks.count)
    }

    private var filteredTasks: [TodoItem] {
        switch selectedFilter {
        case .all:
            return tasks
        case .active:
            return tasks.filter { !$0.isCompleted }
        case .completed:
            return tasks.filter { $0.isCompleted }
        }
    }

    var body: some View {

        ZStack {
            Color(hex: 0x080E0B)
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {

                VStack(spacing: -10) {



                    VStack(spacing: 22) {



                        HStack {
                            Image(systemName: "checkmark.square.fill")
                                .font(.system(size: 27))
                                .foregroundColor(Color(hex: 0xA1E9B5))
                                .padding(13)
                                .background(Color(hex: 0x254B38))
                                .clipShape(RoundedRectangle(cornerRadius: 15))

                            VStack(alignment: .leading, spacing: 3) {
                                Text("My Tasks")
                                    .font(.system(size: 29, weight: .bold))

                                Text("Stay focused. Get it done.")
                                    .font(.system(size: 13))
                                    .foregroundColor(.white.opacity(0.55))
                            }

                            Spacer()

                            Image(systemName: "sun.max.fill")
                                .font(.system(size: 20))
                                .foregroundColor(Color(hex: 0xA1E9B5))
                                .padding(15)
                                .background(Color(hex: 0x254B38))
                                .clipShape(Circle())
                        }



                        VStack(alignment: .leading, spacing: 12) {

                            HStack {
                                VStack(alignment: .leading, spacing: 5) {
                                    Text("TOTAL PROGRESS")
                                        .font(.system(size: 11, weight: .bold))
                                        .tracking(2)
                                        .foregroundColor(.white.opacity(0.55))

                                    Text("\(completedCount) of \(tasks.count) tasks completed")
                                        .font(.system(size: 15, weight: .medium))
                                }

                                Spacer()

                                Text("\(Int(progress * 100))%")
                                    .font(.system(size: 30, weight: .bold))
                                    .foregroundColor(Color(hex: 0xA1E9B5))
                            }

                            GeometryReader { geometry in
                                ZStack(alignment: .leading) {
                                    Capsule()
                                        .fill(Color.white.opacity(0.10))

                                    Capsule()
                                        .fill(Color(hex: 0x91E5A9))
                                        .frame(width: geometry.size.width * progress)
                                }
                            }
                            .frame(height: 9)
                        }
                        .padding(18)
                        .background(Color(hex: 0x10271D))
                        .clipShape(RoundedRectangle(cornerRadius: 20))



                        VStack(spacing: 15) {

                            HStack(spacing: 10) {

                                Image(systemName: "plus")
                                    .foregroundColor(Color(hex: 0x173322))
                                    .font(.system(size: 18, weight: .bold))
                                    .frame(width: 40, height: 40)
                                    .background(Color(hex: 0xA1E9B5))
                                    .clipShape(Circle())

                                TextField("Add a new task...", text: $newTask)
                                    .foregroundColor(.white)
                                    .tint(Color(hex: 0xA1E9B5))
                                    .padding(12)
                                    .background(Color(hex: 0x09140F))
                                    .clipShape(Capsule())

                                Button(action: addTask) {
                                    Text("Add")
                                        .font(.system(size: 14, weight: .bold))
                                        .foregroundColor(Color(hex: 0xC3F5CE))
                                        .padding(.horizontal, 17)
                                        .padding(.vertical, 12)
                                        .background(Color(hex: 0x28543D))
                                        .clipShape(Capsule())
                                }
                            }



                            HStack(spacing: 9) {

                                Text("Priority")
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(.white.opacity(0.7))

                                ForEach(Priority.allCases) { priority in

                                    Button {
                                        selectedPriority = priority
                                    } label: {
                                        Text(priority.rawValue)
                                            .font(.system(size: 12, weight: .semibold))
                                            .foregroundColor(
                                                selectedPriority == priority
                                                ? priority.color
                                                : .white.opacity(0.65)
                                            )
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 8)
                                            .background(
                                                selectedPriority == priority
                                                ? priority.color.opacity(0.17)
                                                : Color.white.opacity(0.05)
                                            )
                                            .clipShape(Capsule())
                                            .overlay {
                                                Capsule()
                                                    .stroke(
                                                        selectedPriority == priority
                                                        ? priority.color.opacity(0.5)
                                                        : Color.white.opacity(0.1),
                                                        lineWidth: 1
                                                    )
                                            }
                                    }
                                }

                                Spacer(minLength: 0)
                            }
                        }



                        HStack(spacing: 8) {

                            ForEach(TaskFilter.allCases) { filter in

                                Button {
                                    selectedFilter = filter
                                } label: {
                                    Text(filter.rawValue)
                                        .font(.system(size: 13, weight: .semibold))
                                        .foregroundColor(
                                            selectedFilter == filter
                                            ? Color(hex: 0x10271D)
                                            : .white.opacity(0.7)
                                        )
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 11)
                                        .background(
                                            selectedFilter == filter
                                            ? Color(hex: 0xA1E9B5)
                                            : Color.white.opacity(0.06)
                                        )
                                        .clipShape(Capsule())
                                }
                            }
                        }



                        HStack {
                            Circle()
                                .fill(Color(hex: 0x65D88D))
                                .frame(width: 7, height: 7)

                            Spacer()

                            Text(isPrinted ? "RECEIPT PRINTED" : "READY TO PRINT")
                                .font(.system(size: 10, weight: .bold))
                                .tracking(2)
                                .foregroundColor(.white.opacity(0.5))

                            Spacer()

                            Circle()
                                .fill(Color(hex: 0x65D88D))
                                .frame(width: 7, height: 7)
                        }
                        .padding(.horizontal, 20)
                        .frame(height: 17)
                        .background(Color(hex: 0x030805))
                        .clipShape(Capsule())
                        .overlay {
                            Capsule()
                                .stroke(Color.white.opacity(0.08), lineWidth: 1)
                        }
                    }
                    .padding(22)
                    .background(
                        LinearGradient(
                            colors: [
                                Color(hex: 0x24523D),
                                Color(hex: 0x10271D),
                                Color(hex: 0x0C1C14)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 35))
                    .overlay {
                        RoundedRectangle(cornerRadius: 35)
                            .stroke(Color(hex: 0x49765A).opacity(0.5), lineWidth: 1)
                    }
                    .shadow(color: .black.opacity(0.4), radius: 25, y: 15)



                    if isPrinted {
                        ReceiptView(
                            tasks: filteredTasks,
                            onToggle: toggleTask,
                            onDelete: deleteTask
                        )
                        .padding(.horizontal, 28)
                        .transition(
                            .move(edge: .top).combined(with: .opacity)
                        )
                        .zIndex(-1)
                    }

                    // PRINT BUTTON

                    Button {
                        withAnimation(.spring(response: 0.8, dampingFraction: 0.78)) {
                            isPrinted.toggle()
                        }
                    } label: {

                        HStack(spacing: 10) {
                            Image(systemName: isPrinted ? "arrow.up.doc" : "printer.fill")

                            Text(isPrinted ? "Hide Receipt" : "Print Tasks")
                        }
                        .font(.system(size: 17, weight: .bold))
                        .foregroundColor(Color(hex: 0x10271D))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(
                            LinearGradient(
                                colors: [
                                    Color(hex: 0xA9F0B8),
                                    Color(hex: 0x78D99B)
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                    }
                    .padding(.horizontal, 25)
                    .padding(.top, 25)
                    .padding(.bottom, 35)
                }
                .padding(.horizontal, 18)
                .padding(.top, 25)
            }
        }
        .preferredColorScheme(.dark)
    }



    private func addTask() {
        let title = newTask.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !title.isEmpty else { return }

        withAnimation {
            tasks.append(
                TodoItem(
                    title: title,
                    priority: selectedPriority
                )
            )
            newTask = ""
            isPrinted = false
            selectedFilter = .all
        }
    }

    private func toggleTask(_ task: TodoItem) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            withAnimation {
                tasks[index].isCompleted.toggle()
            }
        }
    }

    private func deleteTask(_ task: TodoItem) {
        withAnimation {
            tasks.removeAll { $0.id == task.id }
        }
    }
}



struct ReceiptView: View {

    let tasks: [TodoItem]
    let onToggle: (TodoItem) -> Void
    let onDelete: (TodoItem) -> Void

    private var completed: Int {
        tasks.filter { $0.isCompleted }.count
    }

    var body: some View {

        VStack(spacing: 0) {



            Text("MY TASKS")
                .font(.system(size: 25, weight: .black, design: .monospaced))
                .tracking(3)

            Text("DAILY TASK RECEIPT")
                .font(.system(size: 10, weight: .medium, design: .monospaced))
                .tracking(2)
                .foregroundColor(.gray)
                .padding(.top, 5)

            Text(Date.now.formatted(date: .abbreviated, time: .shortened))
                .font(.system(size: 11, design: .monospaced))
                .foregroundColor(.gray)
                .padding(.top, 12)

            dashedLine
                .padding(.vertical, 20)



            HStack {
                Text("YOUR TASKS")
                Spacer()
                Text("STATUS")
            }
            .font(.system(size: 11, weight: .bold, design: .monospaced))

            dashedLine
                .padding(.vertical, 13)

            ForEach(tasks) { task in

                HStack(alignment: .center, spacing: 8) {

                    Button {
                        onToggle(task)
                    } label: {
                        Image(systemName: task.isCompleted
                              ? "checkmark.circle.fill"
                              : "circle")
                            .font(.system(size: 19))
                            .foregroundColor(
                                task.isCompleted
                                ? Color(hex: 0x34865A)
                                : Color(hex: 0x8E8C7F)
                            )
                    }

                    Text(task.title)
                        .font(.system(size: 12, weight: .medium, design: .monospaced))
                        .strikethrough(task.isCompleted)
                        .foregroundColor(Color(hex: 0x292B24))
                        .lineLimit(2)

                    Spacer(minLength: 2)

                    Text(task.priority.rawValue.uppercased())
                        .font(.system(size: 9, weight: .bold, design: .monospaced))
                        .foregroundColor(Color(hex: 0x292B24))
                        .padding(.horizontal, 6)
                        .padding(.vertical, 5)
                        .background(task.priority.color.opacity(0.35))
                        .clipShape(RoundedRectangle(cornerRadius: 4))

                    Button {
                        onDelete(task)
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(.gray)
                    }
                    .padding(.leading, 3)
                }
                .padding(.vertical, 12)

                dashedLine
            }



            HStack {
                Text("COMPLETED")
                Spacer()
                Text("\(completed) / \(tasks.count)")
            }
            .font(.system(size: 12, weight: .bold, design: .monospaced))
            .padding(.top, 20)

            HStack {
                Text("PENDING")
                Spacer()
                Text("\(tasks.count - completed)")
            }
            .font(.system(size: 12, design: .monospaced))
            .padding(.top, 10)

            dashedLine
                .padding(.vertical, 20)

            Text("KEEP GOING. YOU GOT THIS!")
                .font(.system(size: 11, weight: .bold, design: .monospaced))
                .tracking(1)

            Text("* * * * * * * * * * * * * *")
                .font(.system(size: 13, design: .monospaced))
                .padding(.top, 12)

            Text("END OF RECEIPT")
                .font(.system(size: 10, design: .monospaced))
                .foregroundColor(.gray)
                .padding(.top, 8)
        }
        .foregroundColor(Color(hex: 0x292B24))
        .padding(.horizontal, 24)
        .padding(.vertical, 30)
        .frame(maxWidth: .infinity)
        .background(Color(hex: 0xF4F0DF))
        .overlay(alignment: .top) {
            Rectangle()
                .fill(Color(hex: 0xD8D1BB))
                .frame(height: 5)
        }
        .shadow(color: .black.opacity(0.3), radius: 12, y: 10)
    }

    private var dashedLine: some View {
        Rectangle()
            .fill(Color(hex: 0xBDB9A9))
            .frame(height: 1)
            .overlay {
                GeometryReader { geo in
                    Path { path in
                        path.move(to: .zero)
                        path.addLine(to: CGPoint(x: geo.size.width, y: 0))
                    }
                    .stroke(
                        Color(hex: 0xBDB9A9),
                        style: StrokeStyle(lineWidth: 1, dash: [4, 4])
                    )
                }
            }
    }
}



extension Color {
    init(hex: UInt) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: 1
        )
    }
}



#Preview {
    ContentView()
}
