
import Foundation
import SwiftUI
import _SwiftData_SwiftUI

@available(iOS 17.0, *)
struct HomeView: View {
    @Binding var selectedTab: Int
    @Query(sort: \JournalEntry.date, order: .reverse) private var entries: [JournalEntry]
    @Query private var tasks: [TaskItem]
    @Query private var profiles: [UserProfile]
        @State private var showingProfile = false
    
    private var calculatedOptimalWindow: String {
        
        guard !entries.isEmpty else { return "Analyzing data..." }
        
        
        let highEnergyEntries = entries.filter { $0.energy == "High" }
        
        if highEnergyEntries.isEmpty {
            return "Keep logging to find your peak"
        }
        
        
        if let latestHigh = highEnergyEntries.first {
            let formatter = DateFormatter()
            formatter.timeStyle = .short
            let timeString = formatter.string(from: latestHigh.date)
            return "\(timeString) (Based on your peak energy)"
        }
        
        return "Afternoon (Estimated)"
    }
    
    private var personalizedMotivation: (title: String, desc: String) {
            if let lastEntry = entries.first {
                if lastEntry.energy == "Low" {
                    return ("Gentle Progress", "You mentioned feeling tired. Try one 5-min micro-task.")
                } else if lastEntry.mood == "Happy" {
                    return ("High Tide Energy", "You felt great yesterday! Time to tackle your hardest task.")
                }
            }
            return ("Stay Focused", "The secret of getting ahead is getting started.")
        }
    
    var body: some View {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    HStack {
                        VStack(alignment: .leading) {
                           
                            Text("Hello, \(profiles.first?.name ?? "Scholar") ✨")
                                                        .font(.largeTitle)
                                                        .bold()
                        }
                       
                        Spacer()
                        
                        
                        Button(action: { showingProfile = true }) {
                            ZStack {
                                Circle()
                                    .frame(width: 50, height: 50)
                                    .foregroundColor(.blue.opacity(0.1))
                                
                                // Muestra la inicial del usuario
                                Text(String(profiles.first?.name.prefix(1) ?? "S"))
                                    .font(.headline)
                                    .foregroundColor(.blue)
                            }
                        }
                    }
                    .sheet(isPresented: $showingProfile) {
                        ProfileSheet()
                    }
                
//Optimal window
                HStack {
                    Image(systemName: "clock")
                        .foregroundColor(.green)
                    Text("Optimal Window: \(calculatedOptimalWindow)")
                        .font(.subheadline)
                }
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: 15)
                        .fill(Color.green.opacity(0.1))
                )
                .padding(.vertical, 5)
                
// Tide
                let completion = tasks.isEmpty ? 0.0 : Double(tasks.filter { $0.isCompleted }.count) / Double(tasks.count)
                                OceanProgressView(progress: completion)
                                
                                VStack(alignment: .leading) {
                                    Label("Personalized Insight", systemImage: "sparkles")
                                        .foregroundColor(.orange)
                                    Text(personalizedMotivation.title).font(.headline)
                                    Text(personalizedMotivation.desc).font(.subheadline).foregroundColor(.secondary)
                                }
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color.orange.opacity(0.08))
                                .cornerRadius(15)
                
                
                
                Text("Quick Actions").font(.headline)
                
                LazyVGrid(columns:
                            [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                                
                                QuickActionButton(title: "Today's Assignments", subtitle: "View and Manage", icon: "checkmark.square", color: .blue, backgroundColor: Color(red: 0.9, green: 0.95, blue: 1.0)) {
                                    selectedTab = 1
                                }
                                
                                QuickActionButton(title: "Timer ready", subtitle: "Start session", icon: "timer", color: .indigo, backgroundColor: Color(red: 0.92, green: 0.92, blue: 1.0)) {
                                    selectedTab = 2
                                }
                                
                                QuickActionButton(title: "Quick reflection", subtitle: "How was your day?", icon: "pencil.line", color: Color(red: 0.1, green: 0.4, blue: 0.4), backgroundColor: Color(red: 0.88, green: 0.97, blue: 0.92)) {
                                    selectedTab = 3
                                }
                                
                                QuickActionButton(title: "Progress", subtitle: "View Statistics", icon: "chart.bar", color: Color(red: 0.6, green: 0.3, blue: 0.1), backgroundColor: Color(red: 1.0, green: 0.93, blue: 0.85)) {
                                    selectedTab = 4
                                }
                }
                
                // Daily Motivation
                
                
            }
            .padding()
        }
    }
}
#Preview {
    if #available(iOS 17.0, *) {
        HomeView(selectedTab: .constant(0))
    } else {
        // Fallback on earlier versions
    }}
