import SwiftUI

struct OnboardingStep: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let icon: String
    let color: Color
}

let onboardingSteps = [
    OnboardingStep(
        title: "Ride the Wave",
        description: "Manage university life and ADHD by breaking big tasks into manageable 'micro-tides'.",
        icon: "water.waves",
        color: .blue
    ),
    OnboardingStep(
        title: "Oceanic Focus",
        description: "Use our specialized timer to find your peak flow and respect your brain's need for rest.",
        icon: "wave.3.right",
        color: Color(red: 0.4784, green: 0.3529, blue: 0.8196) // mindTidesPurple
    ),
    OnboardingStep(
        title: "Reflective Tides",
        description: "Track your energy and mood to unlock personalized insights about your productivity.",
        icon: "brain.head.profile",
        color: .indigo
    )

]
