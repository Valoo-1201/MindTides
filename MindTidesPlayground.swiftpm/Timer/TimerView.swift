
import SwiftUI
import Combine

extension Color {
    static let mindTidesPurple = Color(
        red: 0.4784,
        green: 0.3529,
        blue: 0.8196
    )
}

// VIEW MODEL
class TimerViewModels: ObservableObject {
    @Published var selectedFocusTime: Int = 30 * 60
    @Published var timeRemaining: Int = 30 * 60
    @Published var isRunning = false
    @Published var isBreakMode = false
    @Published var sessionsCompleted: Int = 0
    
    
    let breakTime: Int = 5 * 60
    private var timer: AnyCancellable?

    func toggleTimer() {
        if isRunning {
            timer?.cancel()
        } else {
            timer = Timer.publish(every: 1, on: .main, in: .common)
                .autoconnect()
                .sink { _ in
                    if self.timeRemaining > 0 {
                        self.timeRemaining -= 1
                    } else {
                        self.handleTimerCompletion()
                    }
                }
        }
        isRunning.toggle()
    }

    func resetTimer() {
        timer?.cancel()
        isRunning = false
        timeRemaining = isBreakMode ? breakTime : selectedFocusTime
    }

    private func handleTimerCompletion() {
        timer?.cancel()
        isRunning = false
        
        if !isBreakMode {
            sessionsCompleted += 1
            isBreakMode = true
            timeRemaining = breakTime
        } else {
            isBreakMode = false
            timeRemaining = selectedFocusTime
        }
    }

    func selectTime(_ minutes: Int) {
        if !isBreakMode {
            selectedFocusTime = minutes * 60
            timeRemaining = selectedFocusTime
        }
    }

    func formatTime() -> String {
        let minutes = timeRemaining / 60
        let seconds = timeRemaining % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

//WAVE SHAPE
struct TideWaveShape: Shape {
    var progress: CGFloat
    var phase: CGFloat
    
    var animatableData: AnimatablePair<CGFloat, CGFloat> {
        get { AnimatablePair(progress, phase) }
        set {
            progress = newValue.first
            phase = newValue.second
        }
    }
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let width = rect.width
        let height = rect.height
        let progressHeight = height * (1 - progress)
        
        path.move(to: CGPoint(x: 0, y: progressHeight))
        
        for x in stride(from: 0, through: width, by: 1) {
            let relativeX = x / width
            let sine = sin(relativeX * 2 * .pi + phase)
            let y = progressHeight + (sine * 6)
            path.addLine(to: CGPoint(x: x, y: y))
        }
        
        path.addLine(to: CGPoint(x: width, y: height))
        path.addLine(to: CGPoint(x: 0, y: height))
        path.closeSubpath()
        
        return path
    }
}
//MAIN VIEW
struct TimerView: View {
    
    @StateObject private var vm = TimerViewModels()
    @State private var phase: CGFloat = 0.0
    let options = [15, 20, 25, 30]
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 25) {
                HStack(spacing: 20) {
                StatusTab(title: "Focus", icon: "brain.head.profile", isActive: !vm.isBreakMode)
                StatusTab(title: "Break", icon: "cup.and.saucer", isActive: vm.isBreakMode)
                }
                .padding(8)
                .background(Color(.systemGray6))
                .clipShape(Capsule())
                .disabled(true)
                
                
                TimeEfficiencyCard()

                // Central Timer
                ZStack {
                    Circle()
                        .stroke(lineWidth: 12)
                        .foregroundColor(vm.isBreakMode ? Color.green.opacity(0.1) : Color.mindTidesPurple.opacity(0.1))
                    
                    ZStack {
                        TideWaveShape(progress: calculateProgress(), phase: phase + 1.5)
                            .fill(vm.isBreakMode ? Color.green.opacity(0.3) : Color.mindTidesPurple.opacity(0.3))
                            .blur(radius: 8)
                        
                        TideWaveShape(progress: calculateProgress(), phase: phase)
                            .fill(
                                LinearGradient(
                                    colors: vm.isBreakMode ? [.green.opacity(0.7), .green.opacity(0.3)] : [.mindTidesPurple.opacity(0.8), .mindTidesPurple.opacity(0.4)],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .blur(radius: 1)
                    }
                    .clipShape(Circle())
                    .onAppear {
                        withAnimation(.linear(duration: 4).repeatForever(autoreverses: false)) {
                            phase = .pi * 2
                        }
                    }

                    VStack(spacing: 4) {
                        Text(vm.formatTime())
                            .font(.system(size: 72, weight: .bold, design: .rounded))
                            .foregroundColor(vm.isBreakMode ? .green : .mindTidesPurple)
                        
                        Text(vm.isRunning ? (vm.isBreakMode ? "Resting..." : "Focusing...") : "Ready to start")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .frame(width: 280, height: 280)

                if !vm.isBreakMode {
                    HStack(spacing: 12) {
                        ForEach(options, id: \.self) { min in
                            Button(action: { vm.selectTime(min) }) {
                                Text("\(min) min")
                                    .font(.callout)
                                    .fontWeight(.light)
                                    
                                    .frame(width: 70, height: 45)
                                    .background(vm.selectedFocusTime == min * 60 ? Color.mindTidesPurple : Color.clear)
                                    .foregroundColor(vm.selectedFocusTime == min * 60 ? .white : .primary)
                                    .cornerRadius(12)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                                    )
                            }
                        }
                    }
                }

                Spacer(minLength: 20)

                // Control Buttons
                VStack(spacing: 20) {
                    HStack(spacing: 45) {
                        Button(action: vm.resetTimer) {
                            Image(systemName: "arrow.clockwise")
                                .font(.title2)
                                .foregroundColor(.mindTidesPurple)
                        }
                        
                        Button(action: vm.toggleTimer) {
                            Image(systemName: vm.isRunning ? "pause.fill" : "play.fill")
                                .font(.system(size: 32))
                                .padding(25)
                                .background(vm.isBreakMode ? Color.green : Color.mindTidesPurple)
                                .foregroundColor(.white)
                                .clipShape(Circle())
                                .shadow(color: (vm.isBreakMode ? Color.green : Color.mindTidesPurple).opacity(0.3), radius: 10, x: 0, y: 5)
                        }
                        
                        Button(action: {}) {
                            Image(systemName: "forward.end.fill")
                                .font(.title2)
                                .foregroundColor(.gray.opacity(0.3))
                        }
                        .disabled(true)
                    }

                    Text("Sessions completed today: \(vm.sessionsCompleted)")
                        .font(.footnote)
                        .fontWeight(.medium)
                        .foregroundColor(.secondary)
                }
                
                if vm.isBreakMode {
                    Text("🧘 Breathe deeply: 4s Inhale, 7s Hold, 8s Exhale")
                        .font(.footnote)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.green.opacity(0.1))
                        .cornerRadius(12)
                        .padding(.top, 10)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
            .padding(.bottom, 30)
        }
        .background(Color(.systemBackground)) 
    }
    
    private func calculateProgress() -> CGFloat {
        let total = vm.isBreakMode ? CGFloat(vm.breakTime) : CGFloat(vm.selectedFocusTime)
        return 1.0 - (CGFloat(vm.timeRemaining) / total)
    }
}
struct StatusTab: View {
    let title: String
    let icon: String
    let isActive: Bool
    
    var body: some View {
        HStack {
            Image(systemName: icon)
            Text(title)
        }
        .font(.subheadline)
        .fontWeight(.semibold)
        .padding(.vertical, 8)
        .padding(.horizontal, 16)
        .background(isActive ? Color.white : Color.clear)
        .foregroundColor(isActive ? Color.mindTidesPurple : .gray)
        .clipShape(Capsule())
        .shadow(color: isActive ? .black.opacity(0.05) : .clear, radius: 3)
    }
}

#Preview {
    TimerView()
}
