import SwiftUI
import Combine

class TimerViewModel: ObservableObject {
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
