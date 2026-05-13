import SwiftUI



@available(iOS 17, *)
struct TaskCard: View {
    let task: TaskItem
    var onSplit: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top) {
                Button(action: {
                    withAnimation { task.isCompleted.toggle() }
                }) {
                    Image(systemName: task.isCompleted ? "checkmark.square.fill" : "square")
                        .foregroundColor(task.isCompleted ? task.priority.color : .gray.opacity(0.3))
                        .font(.system(size: 20))
                }
                
                Text(task.title)
                    .font(.headline)
                    .strikethrough(task.isCompleted)
                    .foregroundColor(Color(red: 0.1, green: 0.2, blue: 0.4))
                    .frame(maxWidth: .infinity, alignment: .leading) // Mantiene el texto alineado a la izquierda siempre
            }
            
            HStack {
                Text(task.priority.rawValue)
                    .font(.caption).bold()
                    .padding(.horizontal, 10).padding(.vertical, 4)
                    .background(task.priority.color.opacity(0.1))
                    .foregroundColor(task.priority.color)
                    .cornerRadius(8)
                
                Spacer()
                
                
                if task.subtasks.isEmpty && !task.isCompleted {
                    Button(action: onSplit) {
                        Label("Split", systemImage: "arrow.left.and.right")
                            .font(.caption).bold()
                            .padding(6)
                            .background(Color.blue.opacity(0.1))
                            .cornerRadius(8)
                    }
                }
            }
            
       
            if !task.subtasks.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    ForEach(task.subtasks, id: \.self) { sub in
                        HStack(spacing: 10) {
                            Rectangle()
                                .frame(width: 2)
                                .foregroundColor(task.priority.color.opacity(0.3))
                            Image(systemName: "circle")
                                .font(.system(size: 8))
                                .foregroundColor(.gray)
                            Text(sub)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        .padding(.leading, 5)
                    }
                }
                .transition(.opacity)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, minHeight: 100, alignment: .topLeading) 
        .background(.ultraThinMaterial)
        .background(task.priority.color.opacity(0.05))
        .cornerRadius(20)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(task.priority.color.opacity(0.15), lineWidth: 1)
        )
        .padding(.horizontal)
    }
}
