import Foundation
struct TimeData {
    let period: String
    let icon: String
    let message: String
}

func getTimeContext() -> TimeData {
    let hour = Calendar.current.component(.hour, from: Date())
    
    switch hour {
    case 5..<12:
        return TimeData(period: "Morning", icon: "sun.max.fill", message: "Peak focus! Your brain is fresh.")
    case 12..<18:
        return TimeData(period: "Afternoon", icon: "sun.horizon.fill", message: "Good rhythm, stay hydrated.")
    default:
        return TimeData(period: "Night", icon: "moon.stars.fill", message: "Rest, your brain needs it.")
    }
}
