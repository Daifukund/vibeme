import CoreHaptics
import Foundation

class HapticEngine: ObservableObject {
    private var engine: CHHapticEngine?
    private var player: CHHapticAdvancedPatternPlayer?
    private var loopTimer: Timer?

    @Published var isEngineRunning = false
    @Published var supportsHaptics = false

    init() {
        checkHapticSupport()
        setupEngine()
    }

    private func checkHapticSupport() {
        supportsHaptics = CHHapticEngine.capabilitiesForHardware().supportsHaptics
    }

    private func setupEngine() {
        guard supportsHaptics else { return }

        do {
            engine = try CHHapticEngine()
            try engine?.start()

            // Handle engine reset
            engine?.resetHandler = { [weak self] in
                print("Haptic engine reset")
                do {
                    try self?.engine?.start()
                } catch {
                    print("Failed to restart engine: \(error)")
                }
            }

            // Handle engine stopped
            engine?.stoppedHandler = { [weak self] reason in
                print("Haptic engine stopped: \(reason)")
                self?.isEngineRunning = false
            }

            isEngineRunning = true
        } catch {
            print("Failed to create haptic engine: \(error)")
        }
    }

    func startVibration(pattern: VibrationPattern, intensity: Float) {
        guard supportsHaptics, let engine = engine else {
            print("Haptic engine not available")
            return
        }

        stopVibration()

        do {
            // Ensure engine is running
            try engine.start()

            // Create pattern with 2-second loops for smooth continuous vibration
            let events = pattern.createHapticEvents(intensity: intensity, duration: 2.0)

            let hapticPattern = try CHHapticPattern(events: events, parameters: [])
            player = try engine.makeAdvancedPlayer(with: hapticPattern)

            // Start the pattern and loop it
            try player?.start(atTime: CHHapticTimeImmediate)

            // Set up a timer to loop the pattern
            loopTimer?.invalidate()
            loopTimer = Timer.scheduledTimer(withTimeInterval: 2.0, repeats: true) { [weak self] _ in
                guard let self = self, let player = self.player else { return }
                do {
                    try player.start(atTime: CHHapticTimeImmediate)
                } catch {
                    print("Failed to loop pattern: \(error)")
                }
            }

            isEngineRunning = true
        } catch {
            print("Failed to start vibration: \(error)")
        }
    }

    func updateIntensity(_ intensity: Float) {
        guard let player = player else { return }

        do {
            let intensityParameter = CHHapticDynamicParameter(
                parameterID: .hapticIntensityControl,
                value: intensity,
                relativeTime: 0
            )
            try player.sendParameters([intensityParameter], atTime: CHHapticTimeImmediate)
        } catch {
            print("Failed to update intensity: \(error)")
        }
    }

    func stopVibration() {
        loopTimer?.invalidate()
        loopTimer = nil

        do {
            try player?.stop(atTime: CHHapticTimeImmediate)
            player = nil
        } catch {
            print("Failed to stop vibration: \(error)")
        }
    }

    deinit {
        stopVibration()
        engine?.stop()
    }
}
