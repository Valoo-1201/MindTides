import SwiftUI
import Charts
import SwiftData

@available(iOS 17.0, *)
struct ProgressView: View {
    
    @Query(sort: \JournalEntry.date, order: .reverse) private var entries: [JournalEntry]
    @Query private var tasks: [TaskItem]
    @Query private var profiles: [UserProfile]
    @Environment(\.modelContext) private var modelContext
    
    // States for manual logging
    @State private var mentalFatigue: Double = 0.5
    @State private var concentrationLevel: Double = 0.8
    @State private var showingSuccess = false

    private var consistencyProgress: Double {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        guard let sevenDaysAgo = calendar.date(byAdding: .day, value: -7, to: today) else { return 0 }
        
        let activeJournalDays = Set(entries.filter { $0.date >= sevenDaysAgo }.map { calendar.startOfDay(for: $0.date) })
        
        let activeCount = activeJournalDays.count
        return Double(activeCount) / 7.0
    }

    private var hourlyStats: [HourlyData] {
        let calendar = Calendar.current
        var stats: [String: (focus: Double, energy: Double, count: Int)] = [:]
        
        let displayHours = ["9am", "11am", "1pm", "3pm", "5pm", "7pm"]
        
        for entry in entries {
            let hour = calendar.component(.hour, from: entry.date)
            let ampm = hour >= 12 ? (hour == 12 ? "12pm" : "\(hour-12)pm") : "\(hour)am"
            

            let energyVal: Double = entry.energy == "High" ? 90 : (entry.energy == "Medium" ? 50 : 20)
            let moodVal: Double = entry.mood == "Happy" ? 90 : (entry.mood == "Neutral" ? 50 : 20)
            
            let current = stats[ampm] ?? (0, 0, 0)
            stats[ampm] = (current.focus + moodVal, current.energy + energyVal, current.count + 1)
        }
        
        return displayHours.map { h in
            if let val = stats[h] {
                return HourlyData(hour: h, focus: val.focus / Double(val.count), energy: val.energy / Double(val.count))
            }
            return HourlyData(hour: h, focus: 0, energy: 0)
        }
    }

    private var bestTimeRange: String {
        let highEnergyEntries = entries.filter { $0.energy == "High" }
        guard let latest = highEnergyEntries.first else { return "Calculating..." }
        
        let formatter = DateFormatter()
        formatter.dateFormat = "h a"
        let start = formatter.string(from: latest.date)
        return "\(start)"
    }

    private var focusPercentage: Int {
        guard !tasks.isEmpty else { return 0 }
        let completed = tasks.filter { $0.isCompleted }.count
        return Int((Double(completed) / Double(tasks.count)) * 100)
    }

    var body: some View {
        ZStack {
            
            LinearGradient(
                colors: [Color(red: 1.0, green: 0.96, blue: 0.92), Color(red: 0.98, green: 0.84, blue: 0.76)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ).ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    BestMomentCard(timeRange: bestTimeRange, percentage: focusPercentage)
                    
                    PerformanceChartCard(data: hourlyStats)
                    
                    
                    FatigueRegistrationCard(
                        fatigue: $mentalFatigue,
                        concentration: $concentrationLevel,
                        isSuccess: $showingSuccess,
                        onSave: { saveQuickFeedback() }
                    )
                    
                    InsightsCard(entryCount: entries.count)
                }
                .padding()
            }
            .navigationTitle("Progress")
        }
    }
    
    // Function to save quick feedback as a journal entry
    private func saveQuickFeedback() {
        let entry = JournalEntry(
            mood: concentrationLevel > 0.6 ? "Happy" : (concentrationLevel > 0.3 ? "Neutral" : "Sad"),
            energy: mentalFatigue < 0.4 ? "High" : (mentalFatigue < 0.7 ? "Medium" : "Low"),
            reflection: "Quick log: Fatigue at \(Int(mentalFatigue * 100))% and Concentration at \(Int(concentrationLevel * 100))%."
        )
        
        modelContext.insert(entry)
        
        do {
            try modelContext.save()
            
            // Visual feedback trigger
            withAnimation {
                showingSuccess = true
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                withAnimation {
                    showingSuccess = false
                }
            }
        } catch {
            print("Failed to save entry: \(error)")
        }
    }
}

//Subviews

struct BestMomentCard: View {
    let timeRange: String
    let percentage: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label("Your Best Time", systemImage: "sparkles")
                .foregroundColor(.orange).font(.subheadline).bold()
            
            Text(timeRange)
                .font(.system(size: 40, weight: .bold))
                .foregroundColor(Color(red: 0.1, green: 0.2, blue: 0.4))
            
            Text("\(percentage)% tasks completed this week")
                .font(.headline).foregroundColor(.secondary)
            
            Text(percentage > 50 ? "🧠 Your productivity is peaking! Keep it up." : "🌊 A bit of a low tide. Try smaller tasks today.")
                .font(.footnote).padding().background(Color.green.opacity(0.1)).cornerRadius(15)
        }
        .padding().frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white).cornerRadius(25).shadow(color: .black.opacity(0.05), radius: 10)
    }
}

struct PerformanceChartCard: View {
    let data: [HourlyData]
    
    var body: some View {
        VStack(alignment: .leading) {
            Label("Performance by Hour", systemImage: "clock").font(.headline).padding(.bottom)
            
            Chart {
                ForEach(data) { item in
                    AreaMark(x: .value("Hour", item.hour), y: .value("Focus", item.focus))
                        .foregroundStyle(Color.orange.opacity(0.3)).interpolationMethod(.catmullRom)
                    
                    LineMark(x: .value("Hour", item.hour), y: .value("Focus", item.focus))
                        .foregroundStyle(.orange).interpolationMethod(.catmullRom)
                    
                    LineMark(x: .value("Hour", item.hour), y: .value("Energy", item.energy))
                        .foregroundStyle(.green.opacity(0.5)).interpolationMethod(.catmullRom)
                }
            }
            .frame(height: 200)
            
            HStack {
                Label("Focus (Mood)", systemImage: "circle.fill").foregroundColor(.orange)
                Label("Energy", systemImage: "circle.fill").foregroundColor(.green.opacity(0.5))
            }
            .font(.caption)
        }
        .padding().background(Color.white).cornerRadius(25).shadow(color: .black.opacity(0.05), radius: 10)
    }
}

struct FatigueRegistrationCard: View {
    @Binding var fatigue: Double
    @Binding var concentration: Double
    @Binding var isSuccess: Bool
    var onSave: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Label("Log Your Fatigue", systemImage: "brain.head.profile").font(.headline)
            Slider(value: $fatigue).tint(.orange)
            
            Text("Concentration").font(.subheadline)
            Slider(value: $concentration).tint(.yellow)
            
            Button(action: onSave) {
                HStack {
                    if isSuccess {
                        Image(systemName: "checkmark.circle.fill")
                        Text("Saved!")
                    } else {
                        Text("Save Feedback")
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(isSuccess ? Color.green : Color.orange)
                .foregroundColor(.white)
                .cornerRadius(15)
            }
            .disabled(isSuccess)
        }
        .padding().background(Color.white).cornerRadius(25).shadow(color: .black.opacity(0.05), radius: 10)
    }
}

struct InsightsCard: View {
    let entryCount: Int
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("Personalized Insights", systemImage: "lightbulb.fill").foregroundColor(.orange)
            if entryCount < 3 {
                Text("✓ Keep logging your mood to unlock more accurate insights.")
            } else {
                Text("✓ You complete more tasks when you log High energy in the morning.")
                Text("✓ Your focus drops after 5pm; consider a short break.")
            }
        }
        .font(.footnote).padding().frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.blue.opacity(0.05)).cornerRadius(20)
    }
}

#Preview {
    NavigationStack { if #available(iOS 17.0, *) {
        ProgressView()
    } else {
        // Fallback on earlier versions
    } }
}

