import Foundation
import SwiftData
import SwiftUI

enum Priority: String, Codable, CaseIterable {
    case high = "High"
    case medium = "Medium"
    case low = "Low"
    
    var color: Color {
        switch self {
        case .high: return .red
        case .medium: return .orange
        case .low: return .green
        }
    }
}

@available(iOS 17, *)
@Model
final class TaskItem {
    @Attribute(.unique) var id: UUID
    var title: String
    var priorityString: String
    var subtasks: [String]
    var isCompleted: Bool
    
    var priority: Priority {
        get { Priority(rawValue: priorityString) ?? .medium }
        set { priorityString = newValue.rawValue }
    }

    init(
        title: String,
        priority: Priority = .medium,
        subtasks: [String] = [],
        isCompleted: Bool = false
    ) {
        self.id = UUID()
        self.title = title
        self.priorityString = priority.rawValue
        self.subtasks = subtasks
        self.isCompleted = isCompleted
    }
}
