import Foundation
import SwiftData

@available(iOS 17, *)
@Model
final class UserProfile {
    var name: String
    var university: String
    var major: String
    var semester: Int
    var researchInterest: String // Ejemplo: "Quantum Dynamics" o "Rocketry"
    var studyStreak: Int
    
    init(name: String = "User", university: String = "UDLAP", major: String = "Physics", semester: Int = 2, researchInterest: String = "General Physics", studyStreak: Int = 0) {
        self.name = name
        self.university = university
        self.major = major
        self.semester = semester
        self.researchInterest = researchInterest
        self.studyStreak = studyStreak
    }
}
