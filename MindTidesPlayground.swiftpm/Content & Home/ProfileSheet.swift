import SwiftUI
import SwiftData

@available(iOS 17.0, *)
struct ProfileSheet: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var profiles: [UserProfile]
    @Environment(\.dismiss) private var dismiss
    
    @State private var name: String = ""
    @State private var university: String = ""
    @State private var major: String = ""
    @State private var interest: String = ""
    @State private var semester: Int = 2
    
    var body: some View {
        NavigationStack {
            ZStack {
                
                LinearGradient(colors: [.orange.opacity(0.2), .blue.opacity(0.2)], startPoint: .topLeading, endPoint: .bottomTrailing)
                    .ignoresSafeArea()
                
                Form {
                    Section(header: Text("PERSONAL IDENTITY").font(.caption).bold()) {
                        TextField("Name", text: $name)
                    }
                    
                    Section(header: Text("ACADEMIC DETAILS").font(.caption).bold()) {
                        TextField("University", text: $university)
                        TextField("Major", text: $major)
                        Stepper("Semester: \(semester)", value: $semester, in: 1...10)
                    }
                    
                    Section(header: Text("RESEARCH INTEREST").font(.caption).bold()) {
                        TextField("e.g. Quantum Dynamics", text: $interest)
                    }
                }
                
                .scrollContentBackground(.hidden)
            }
            
            .background(.ultraThinMaterial)
            .navigationTitle("Student Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveChanges()
                    }
                    .bold()
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .onAppear {
                if let profile = profiles.first {
                    name = profile.name
                    university = profile.university
                    major = profile.major
                    interest = profile.researchInterest
                    semester = profile.semester
                }
            }
        }
    }
    
    private func saveChanges() {
        if let profile = profiles.first {
            profile.name = name
            profile.university = university
            profile.major = major
            profile.researchInterest = interest
            profile.semester = semester
        } else {
            let newProfile = UserProfile(name: name, university: university, major: major, semester: semester, researchInterest: interest)
            modelContext.insert(newProfile)
        }
        
        UINotificationFeedbackGenerator().notificationOccurred(.success)
        dismiss()
    }
}
#Preview {
    if #available(iOS 17.0, *) {
        ProfileSheet()
    } else {
        // Fallback on earlier versions
    }
}
