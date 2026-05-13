import SwiftUI
import SwiftData

@available(iOS 17.0, *)
struct TasksView: View {
    @Query(sort: \TaskItem.priorityString) private var tasks: [TaskItem]
    @Environment(\.modelContext) private var modelContext
    @State private var showingAddTask = false
    
   
    private var pendingTasks: [TaskItem] { tasks.filter { !$0.isCompleted } }
    private var completedTasks: [TaskItem] { tasks.filter { $0.isCompleted } }
    
    // Progress
    private var progress: Double {
        tasks.isEmpty ? 0 : Double(completedTasks.count) / Double(tasks.count)
    }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 25) {
                        
                        headerStatsView
                        
                        if !pendingTasks.isEmpty {
                            taskSection(title: "Upcoming Assignments", items: pendingTasks)
                        } else if tasks.isEmpty {
                            emptyStateView
                        }

                      
                        if !completedTasks.isEmpty {
                            taskSection(title: "Completed", items: completedTasks)
                                .opacity(0.7)
                        }
                        
                        Spacer(minLength: 120)
                    }
                    .padding()
                }
                
                addTaskButton
            }
            .navigationTitle("My Tasks")
            .sheet(isPresented: $showingAddTask) {
                AddTaskView()
            }
        }
    }

    private var headerStatsView: some View {
        HStack(spacing: 20) {
            VStack(alignment: .leading) {
                Text("\(completedTasks.count)/\(tasks.count)")
                    .font(.system(.title, design: .rounded)).bold()
                Text("Tasks done")
                    .font(.footnote).foregroundColor(.secondary)
            }
            
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(Color.gray.opacity(0.1))
                    Capsule()
                        .fill(LinearGradient(colors: [.blue, .cyan], startPoint: .leading, endPoint: .trailing))
                        .frame(width: geo.size.width * CGFloat(progress))
                }
            }
            .frame(height: 12)
        }
        .padding()
        .background(Color.blue.opacity(0.05))
        .cornerRadius(20)
    }

    private func taskSection(title: String, items: [TaskItem]) -> some View {
        VStack(alignment: .leading, spacing: 15) {
            Text(title)
                .font(.headline)
                .foregroundColor(.secondary)
                .padding(.leading, 5)
            
            ForEach(items) { task in
                TaskCard(task: task) {
                    splitTaskIntoSubtasks(task)
                }
            }
        }
    }

   
    private var addTaskButton: some View {
        Button(action: { showingAddTask = true }) {
            HStack {
                Image(systemName: "plus.circle.fill")
                Text("Add New Task")
            }
            .font(.system(size: 20, weight: .bold, design: .rounded))
            .foregroundColor(Color(red: 0.1, green: 0.2, blue: 0.5))
            .padding(.horizontal, 80)
            .padding(.vertical, 20)
            .background(.ultraThinMaterial)
            .background(LinearGradient(
                colors: [Color.blue.opacity(1), Color.cyan.opacity(0.8)],
                startPoint: .leading,
                endPoint: .trailing
            
        ))
            .clipShape(Capsule())
            .shadow(color: .black.opacity(0.1), radius: 10, y: 5)
        }
        .padding(.bottom, 20)
    }

    private var emptyStateView: some View {
        VStack(spacing: 15) {
            Image(systemName: "tray")
                .font(.system(size: 50))
                .foregroundColor(.gray.opacity(0.5))
            Text("All clear for now!")
                .font(.headline).foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 50)
    }

    private func splitTaskIntoSubtasks(_ task: TaskItem) {
        withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
            let suggested = LogicManager.split(taskTitle: task.title)
            task.subtasks = suggested
        }
    }
}
#Preview {
    if #available(iOS 17.0, *) {
        TasksView()
    } else {
        // Fallback on earlier versions
    }
}
