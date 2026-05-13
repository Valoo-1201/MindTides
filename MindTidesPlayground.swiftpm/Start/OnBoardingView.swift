import SwiftUI
import SwiftData

struct OnboardingView: View {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    @State private var currentStep = 0
    @State private var showProfileSetup = false
    
    var body: some View {
        ZStack {
            // Fondo oceánico consistente con la app
            LinearGradient(
                colors: [Color.blue.opacity(0.1), Color.purple.opacity(0.05)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ).ignoresSafeArea()
            
            if !showProfileSetup {
                VStack {
                    HStack {
                        Spacer()
                        Button("Skip") { withAnimation { showProfileSetup = true } }
                            .foregroundColor(.secondary)
                            .font(.subheadline)
                    }
                    .padding()

                    TabView(selection: $currentStep) {
                        ForEach(0..<onboardingSteps.count, id: \.self) { index in
                            VStack(spacing: 40) {
                                // Icono principal con sombra suave
                                ZStack {
                                    Circle()
                                        .fill(onboardingSteps[index].color.opacity(0.1))
                                        .frame(width: 150, height: 150)
                                    
                                    Image(systemName: onboardingSteps[index].icon)
                                        .font(.system(size: 80))
                                        .foregroundColor(onboardingSteps[index].color)
                                }
                                
                                VStack(spacing: 20) {
                                    Text(onboardingSteps[index].title)
                                        .font(.system(size: 32, weight: .bold, design: .rounded))
                                        .foregroundColor(Color(red: 0.1, green: 0.2, blue: 0.4))
                                    
                                    Text(onboardingSteps[index].description)
                                        .multilineTextAlignment(.center)
                                        .font(.body)
                                        .foregroundColor(.secondary)
                                        .padding(.horizontal, 40)
                                }
                            }
                            .tag(index)
                        }
                    }
                    .tabViewStyle(PageTabViewStyle(indexDisplayMode: .always))
                    
                    Button(action: {
                        if currentStep < onboardingSteps.count - 1 {
                            withAnimation { currentStep += 1 }
                        } else {
                            withAnimation { showProfileSetup = true }
                        }
                    }) {
                        Text(currentStep == onboardingSteps.count - 1 ? "Start My Journey" : "Next")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(onboardingSteps[currentStep].color)
                            .foregroundColor(.white)
                            .cornerRadius(20)
                            .padding(.horizontal, 40)
                            .shadow(color: onboardingSteps[currentStep].color.opacity(0.3), radius: 10, y: 5)
                    }
                    .padding(.bottom, 60)
                }
            } else {
                if #available(iOS 17.0, *) {
                    InitialProfileSetupView()
                        .transition(.move(edge: .trailing))
                } else {
                    // Fallback on earlier versions
                }
            }
        }
    }
}

@available(iOS 17.0, *)
struct InitialProfileSetupView: View {
    @Environment(\.modelContext) private var modelContext
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    
    // Campos del perfil basados en tu modelo UserProfile
    @State private var name = ""
    @State private var university = "UDLAP"
    @State private var major = "Physics"
    @State private var researchInterest = ""
    @State private var semester = 2
    
    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                VStack(spacing: 10) {
                    Text("Create Your Profile")
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                    Text("Let's personalize MindTides for you.")
                        .foregroundColor(.secondary)
                }
                .padding(.top, 40)

                VStack(alignment: .leading, spacing: 20) {
                    customTextField(label: "What's your name?", placeholder: "Your name", text: $name)
                    
                    customTextField(label: "University", placeholder: "e.g. UDLAP", text: $university)
                    
                    customTextField(label: "Major", placeholder: "e.g. Physics", text: $major)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Current Semester: \(semester)")
                            .font(.headline)
                        Stepper("", value: $semester, in: 1...12)
                            .labelsHidden()
                    }
                    
                    customTextField(label: "Research Interest", placeholder: "e.g. Rocketry", text: $researchInterest)
                }
                .padding(.horizontal)

                Button(action: {
                    if #available(iOS 17, *) {
                        let profile = UserProfile(
                            name: name,
                            university: university,
                            major: major,
                            semester: semester,
                            researchInterest: researchInterest
                        )
                        modelContext.insert(profile)
                        
                        withAnimation {
                            hasCompletedOnboarding = true
                        }
                    } else {
                        // Fallback on earlier versions
                    }
                    
                    
                }) {
                    Text("Dive In")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(name.isEmpty ? Color.gray.opacity(0.3) : Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(20)
                }
                .disabled(name.isEmpty)
                .padding(.horizontal)
                .padding(.bottom, 40)
            }
        }
    }
    
    private func customTextField(label: String, placeholder: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label).font(.headline)
            TextField(placeholder, text: text)
                .padding()
                .background(Color.white)
                .cornerRadius(12)
                .shadow(color: .black.opacity(0.05), radius: 5)
                .preferredColorScheme(.light)
        }
    }
}
