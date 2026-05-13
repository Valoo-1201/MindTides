import Foundation

struct HourlyData: Identifiable {
    let id = UUID()
    let hour: String
    let focus: Double
    let energy: Double
}

struct WeeklyTrend: Identifiable {
    let id = UUID()
    let day: String
    let value: Double
}
