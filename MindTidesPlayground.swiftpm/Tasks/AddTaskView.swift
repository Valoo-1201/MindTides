import SwiftUI
import SwiftData

@available(iOS 17.0, *)
struct AddTaskView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var title: String = ""
    @State private var priority: Priority = .medium
    @FocusState private var isTitleFocused: Bool

    var body: some View {
        NavigationStack {
            ZStack {
                
                LinearGradient(
                    colors: [.cyan.opacity(0.08), .blue.opacity(0.2)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                Form {
                   
                    Section {
                        HStack {
                            TextField("What needs to be done?", text: $title, axis: .vertical)
                                .font(.body)
                                .lineLimit(1...5)
                                .focused($isTitleFocused)
                            
                            if !title.isEmpty {
                                Button { title = "" } label: {
                                    Image(systemName: "xmark.circle.fill")
                                        .foregroundColor(.secondary)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    } header: {
                        Text("Task Description")
                    }

                    Section {
                        Picker("Priority", selection: $priority) {
                            ForEach(Priority.allCases, id: \.self) { prio in
                                Label {
                                    Text(prio.rawValue.capitalized)
                                } icon: {
                                    Image(systemName: priorityIcon(for: prio))
                                        .foregroundColor(priorityColor(for: prio))
                                }
                                .tag(prio)
                            }
                        }
                        .pickerStyle(.navigationLink)
                    } footer: {
                        Text("High priority tasks will be highlighted in your main list.")
                    }
                }
                
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("New Task")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveTask()
                    }
                    .fontWeight(.bold)
                    .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
            .onAppear {
                isTitleFocused = true
            }
        }
    }
    
    private func priorityIcon(for priority: Priority) -> String {
        switch priority {
        case .high: return "exclamationmark.triangle.fill"
        case .medium: return "minus.circle.fill"
        case .low: return "arrow.down.circle.fill"
        }
    }

    private func priorityColor(for priority: Priority) -> Color {
        switch priority {
        case .high: return .red
        case .medium: return .orange
        case .low: return .blue
        }
    }

    private func saveTask() {
        let newTask = TaskItem(title: title, priority: priority)
        modelContext.insert(newTask)
        
        do {
            try modelContext.save()
            dismiss()
        } catch {
            print("Failed to save task: \(error.localizedDescription)")
        }
    }
}
#Preview {
    if #available(iOS 17.0, *) {
        AddTaskView()
    } else {
        // Fallback on earlier versions
    }
}
