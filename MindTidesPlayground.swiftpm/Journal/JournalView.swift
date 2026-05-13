import SwiftUI
import SwiftData

@available(iOS 17.0, *)
struct JournalView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \JournalEntry.date, order: .reverse) private var entries: [JournalEntry]
    
    @State private var mood = "Neutral"
    @State private var energy = "Medium"
    @State private var whatWorked = ""
    @State private var distractions = ""
    @State private var dailyReflection = ""
    @State private var phase = 0.0
    @FocusState private var focusedField: Field?
        
        enum Field {
            case whatWorked
            case distractions
            case reflection
        }
    
    var body: some View {
        ZStack {
           
            
            ScrollView {
                VStack(alignment: .leading, spacing: 28) {
                    
                    Text("Daily Reflection")
                        .font(.largeTitle.bold())
                        .foregroundStyle(.black.opacity(0.9))
                        .padding(.horizontal)
                        .padding(.top, 8)
                    
                    // Mood selector
                    sectionCard {
                        VStack(alignment: .leading, spacing: 14) {
                            
                            Text("How do you feel today?")
                                .font(.title3.bold())
                                .foregroundStyle(.black.opacity(0.9))
                            
                            
                            
                            HStack(spacing: 12) {
                                MoodButton(
                                    label: "Happy",
                                    icon: "face.smiling.fill", // SF Symbol para feliz
                                    color: .green,
                                    isSelected: mood == "Happy"
                                ) { mood = "Happy" }
                                
                                MoodButton(
                                    label: "Neutral",
                                    icon: "face.dashed.fill", // SF Symbol para neutral
                                    color: .orange,
                                    isSelected: mood == "Neutral"
                                ) { mood = "Neutral" }
                                
                                MoodButton(
                                    label: "Low",
                                    icon: "cloud.rain.fill", // SF Symbol para triste
                                    color: .red,
                                    isSelected: mood == "Low"
                                ) { mood = "Low" }
                            }
                        }
                    }
                    
                    // Energy selector
                    sectionCard {
                        VStack(alignment: .leading, spacing: 14) {
                            Text("Energy level")
                                .font(.title3.bold())
                                .foregroundStyle(.black.opacity(0.9))
                            
                            HStack(spacing: 12) {
                                EnergyButton(
                                    label: "High", icon: "bolt.fill", color: .purple,
                                    isSelected: energy == "High"
                                ) { energy = "High" }
                                
                                EnergyButton(
                                    label: "Medium", icon: "cup.and.saucer.fill", color: .indigo,
                                    isSelected: energy == "Medium"
                                ) { energy = "Medium" }
                                
                                EnergyButton(
                                    label: "Low", icon: "moon.fill", color: .blue,
                                    isSelected: energy == "Low"
                                ) { energy = "Low" }
                            }
                        }
                    }
                    
                    // Text fields
                    VStack(spacing: 24) {
                        journalField(
                            title: "What worked well?",
                            text: $whatWorked,
                            placeholder: "Ex: The 25-minute timer helped me stay focused..."
                        )
                        .focused($focusedField, equals: .whatWorked)
                        
                        journalField(
                            title: "What distracted me?",
                            text: $distractions,
                            placeholder: "Ex: Social media, background noise..."
                        )
                        .focused($focusedField, equals: .distractions)
                        
                        journalField(
                            title: "Daily reflection",
                            text: $dailyReflection,
                            placeholder: "What did you discover today about how you work?"
                        )
                        .focused($focusedField, equals: .reflection)
                    }
                    .padding(.horizontal, 4)
                    
                    // Save button
                    Button(action: saveEntry) {
                        HStack(spacing: 12) {
                            Spacer()
                            
                            Image(systemName: "pencil.line")
                                .font(.system(size: 22, weight: .bold, design: .rounded))
                            
                            Text("Save Entry")
                                .font(.system(size: 22, weight: .bold, design: .rounded))
                            
                            Spacer()
                        }
                        
                        .foregroundColor(Color(red: 0.0471,green: 0.1686,blue: 0.0627))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(
                            LinearGradient(
                                colors: [Color.green.opacity(1), Color.green.opacity(0.7)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 20, style: .continuous)
                                .stroke(Color.black.opacity(0.15), lineWidth: 1)
                        )
                        .shadow(color: .indigo.opacity(0.4), radius: 12, x: 0, y: 6)
                    }
                    .disabled(dailyReflection.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    .opacity(dailyReflection.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? 0.6 : 1.0)
                    .padding(.horizontal)
                                      
                    
                    if !entries.isEmpty {
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Previous entries")
                                .font(.title2.bold())
                                .foregroundStyle(.black.opacity(0.85))
                                .padding(.horizontal)
                            
                            ForEach(entries) { entry in
                                historyCard(entry: entry)
                            }
                        }
                        .padding(.top, 12)
                    }
                }
                .padding(.vertical, 20)
            }
        }
    }
        
    @ViewBuilder
    private func sectionCard<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        content()
            .padding(20)
            .background(Color.green.opacity(0.07))
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .stroke(Color.white.opacity(0.98), lineWidth: 1)
            )
            .shadow(color: .black.opacity(0.15), radius: 10, x: 0, y: 5)
            .padding(.horizontal)
    }
    
    private func journalField(title: String, text: Binding<String>, placeholder: String) -> some View {
        sectionCard {
            VStack(alignment: .leading, spacing: 10) {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.black.opacity(0.9))
                
                TextField(placeholder, text: text, axis: .vertical)
                    .font(.body)
                    .foregroundStyle(.black.opacity(0.85))
                    .tint(.cyan)
                    .padding(14)
                    .background(Color.white.opacity(0.68))
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(Color.white.opacity(0.68), lineWidth: 1)
                    )
            }
        }
    }
    
    @available(iOS 17, *)
    @available(iOS 17, *)
    private func historyCard(entry: JournalEntry) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(entry.date.formatted(.dateTime.day().month().year()))
                    .font(.subheadline.bold())
                    .foregroundStyle(.black.opacity(0.9))
                
                Spacer()
                
                HStack(spacing: 12) {
                    Text(entry.mood)
                        .font(.caption.bold())
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(moodColor(entry.mood).opacity(0.25))
                        .clipShape(Capsule())
                    
                    Label(entry.energy, systemImage: energyIcon(entry.energy))
                                        .font(.caption.bold())
                                        .foregroundStyle(energyColor(entry.energy))
                }
            }
            
            if !entry.reflection.isEmpty {
                Text(entry.reflection)
                    .font(.callout)
                    .foregroundStyle(.black.opacity(0.8))
                    .lineLimit(4)
            }
            
            if !entry.whatWorked.isEmpty {
                Text("Worked: \(entry.whatWorked)")
                    .font(.caption)
                    .foregroundStyle(.green.opacity(0.9))
            }
        }
        .padding(18)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.black.opacity(0.1), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.12), radius: 8)
        .padding(.horizontal)
    }
    
    private func moodColor(_ mood: String) -> Color {
        switch mood {
        case "Happy": return .green
        case "Neutral": return .orange
        case "Low": return .red
        default: return .gray
        }
    }
    
    private func energyIcon(_ energy: String) -> String {
        switch energy {
        case "High": return "bolt.fill"
        case "Medium": return "cup.and.saucer.fill"
        case "Low": return "moon.fill"
        default: return "questionmark"
        }
    }
    
    private func energyColor(_ energy: String) -> Color {
        switch energy {
        case "High": return .purple
        case "Medium": return .indigo
        case "Low": return .blue
        default: return .gray
        }
    }
    
    private func saveEntry() {
        let trimmedReflection = dailyReflection.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedReflection.isEmpty else { return }
        
        let newEntry = JournalEntry(
            mood: mood,
            energy: energy,
            whatWorked: whatWorked.trimmingCharacters(in: .whitespacesAndNewlines),
            distractions: distractions.trimmingCharacters(in: .whitespacesAndNewlines),
            reflection: trimmedReflection
        )
        
        modelContext.insert(newEntry)
        focusedField = nil
        
        withAnimation(.easeInOut(duration: 0.4)) {
            whatWorked = ""
            distractions = ""
            dailyReflection = ""
            mood = "Neutral"
            energy = "Medium"
        }
    }
}

#Preview {
    NavigationStack {
        if #available(iOS 17.0, *) {
            JournalView()
        } else {
            // Fallback on earlier versions
        }
    }
}

