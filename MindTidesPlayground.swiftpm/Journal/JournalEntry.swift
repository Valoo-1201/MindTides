import Foundation
import Foundation
import SwiftData

@available(iOS 17, *)
@Model
final class JournalEntry {
    var date: Date
    var mood: String
    var energy: String
    var whatWorked: String
    var distractions: String
    var reflection: String
    
    init(mood: String = "Normal", energy: String = "Medium", whatWorked: String = "", distractions: String = "", reflection: String = "") {
        self.date = Date()
        self.mood = mood
        self.energy = energy
        self.whatWorked = whatWorked
        self.distractions = distractions
        self.reflection = reflection
    }
}
