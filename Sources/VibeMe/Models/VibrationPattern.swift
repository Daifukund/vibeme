import Foundation
import CoreHaptics

enum VibrationPattern: String, CaseIterable, Identifiable {
    case continuous = "Continuous"
    case pulse = "Pulse"
    case wave = "Wave"
    case heartbeat = "Heartbeat"
    case random = "Random"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .continuous:
            return "waveform"
        case .pulse:
            return "waveform.path.ecg"
        case .wave:
            return "water.waves"
        case .heartbeat:
            return "heart.fill"
        case .random:
            return "shuffle"
        }
    }

    var description: String {
        switch self {
        case .continuous:
            return "Steady vibration"
        case .pulse:
            return "Rhythmic pulses"
        case .wave:
            return "Smooth waves"
        case .heartbeat:
            return "Like a heartbeat"
        case .random:
            return "Unpredictable pattern"
        }
    }

    // Create haptic pattern events based on the pattern type
    func createHapticEvents(intensity: Float, duration: TimeInterval = 1.0) -> [CHHapticEvent] {
        var events: [CHHapticEvent] = []

        switch self {
        case .continuous:
            events.append(CHHapticEvent(
                eventType: .hapticContinuous,
                parameters: [
                    CHHapticEventParameter(parameterID: .hapticIntensity, value: intensity),
                    CHHapticEventParameter(parameterID: .hapticSharpness, value: 0.5)
                ],
                relativeTime: 0,
                duration: duration
            ))

        case .pulse:
            // Create pulse pattern: 0.2s on, 0.3s off
            let pulseCount = Int(duration / 0.5)
            for i in 0..<pulseCount {
                events.append(CHHapticEvent(
                    eventType: .hapticTransient,
                    parameters: [
                        CHHapticEventParameter(parameterID: .hapticIntensity, value: intensity),
                        CHHapticEventParameter(parameterID: .hapticSharpness, value: 0.5)
                    ],
                    relativeTime: TimeInterval(i) * 0.5
                ))
            }

        case .wave:
            // Create wave pattern with varying intensity
            let steps = 10
            for i in 0..<steps {
                let progress = Float(i) / Float(steps)
                let waveIntensity = intensity * (0.3 + 0.7 * sin(progress * .pi * 2))
                events.append(CHHapticEvent(
                    eventType: .hapticContinuous,
                    parameters: [
                        CHHapticEventParameter(parameterID: .hapticIntensity, value: waveIntensity),
                        CHHapticEventParameter(parameterID: .hapticSharpness, value: 0.3)
                    ],
                    relativeTime: TimeInterval(i) * (duration / Double(steps)),
                    duration: duration / Double(steps)
                ))
            }

        case .heartbeat:
            // Create heartbeat pattern: lub-dub
            let beatCount = Int(duration / 0.8)
            for i in 0..<beatCount {
                let baseTime = TimeInterval(i) * 0.8
                // First beat (lub)
                events.append(CHHapticEvent(
                    eventType: .hapticTransient,
                    parameters: [
                        CHHapticEventParameter(parameterID: .hapticIntensity, value: intensity),
                        CHHapticEventParameter(parameterID: .hapticSharpness, value: 0.7)
                    ],
                    relativeTime: baseTime
                ))
                // Second beat (dub)
                events.append(CHHapticEvent(
                    eventType: .hapticTransient,
                    parameters: [
                        CHHapticEventParameter(parameterID: .hapticIntensity, value: intensity * 0.7),
                        CHHapticEventParameter(parameterID: .hapticSharpness, value: 0.5)
                    ],
                    relativeTime: baseTime + 0.15
                ))
            }

        case .random:
            // Create random pattern
            let eventCount = Int(duration * 3) // ~3 events per second
            for i in 0..<eventCount {
                let randomIntensity = intensity * (0.4 + Float.random(in: 0...0.6))
                let randomSharpness = Float.random(in: 0.2...0.8)
                events.append(CHHapticEvent(
                    eventType: .hapticTransient,
                    parameters: [
                        CHHapticEventParameter(parameterID: .hapticIntensity, value: randomIntensity),
                        CHHapticEventParameter(parameterID: .hapticSharpness, value: randomSharpness)
                    ],
                    relativeTime: TimeInterval(i) * (duration / Double(eventCount))
                ))
            }
        }

        return events
    }
}
