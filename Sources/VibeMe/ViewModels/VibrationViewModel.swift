import SwiftUI
import Combine

class VibrationViewModel: ObservableObject {
    @Published var selectedPattern: VibrationPattern = .continuous
    @Published var intensity: Double = 0.7
    @Published var isVibrating = false
    @Published var isLocked = false
    @Published var selectedTimer: TimerDuration = .none
    @Published var remainingTime: TimeInterval = 0
    @Published var showTimerPicker = false

    private let hapticEngine = HapticEngine()
    private var timer: Timer?
    private var cancellables = Set<AnyCancellable>()

    var intensityPercentage: Int {
        Int(intensity * 100)
    }

    var formattedRemainingTime: String {
        let minutes = Int(remainingTime) / 60
        let seconds = Int(remainingTime) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }

    var showRemainingTime: Bool {
        isVibrating && selectedTimer != .none
    }

    func toggleVibration() {
        if isVibrating {
            stopVibration()
        } else {
            startVibration()
        }
    }

    func startVibration() {
        guard !isVibrating else { return }

        isVibrating = true
        hapticEngine.startVibration(pattern: selectedPattern, intensity: Float(intensity))

        // Start timer if selected
        if selectedTimer != .none {
            remainingTime = selectedTimer.seconds
            startTimer()
        }
    }

    func stopVibration() {
        guard isVibrating else { return }

        isVibrating = false
        hapticEngine.stopVibration()
        stopTimer()
        remainingTime = 0
    }

    func updatePattern(_ pattern: VibrationPattern) {
        selectedPattern = pattern
        if isVibrating {
            // Restart with new pattern
            hapticEngine.startVibration(pattern: pattern, intensity: Float(intensity))
        }
    }

    func updateIntensity(_ newIntensity: Double) {
        intensity = newIntensity
        if isVibrating {
            hapticEngine.updateIntensity(Float(newIntensity))
        }
    }

    func toggleLock() {
        isLocked.toggle()
    }

    func setTimer(_ duration: TimerDuration) {
        selectedTimer = duration
        showTimerPicker = false
    }

    private func startTimer() {
        stopTimer()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }

            if self.remainingTime > 0 {
                self.remainingTime -= 1
            } else {
                self.stopVibration()
            }
        }
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }

    deinit {
        stopVibration()
    }
}
