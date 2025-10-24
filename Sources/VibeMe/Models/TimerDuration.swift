import Foundation

enum TimerDuration: Int, CaseIterable, Identifiable {
    case none = 0
    case oneMinute = 1
    case twoMinutes = 2
    case threeMinutes = 3
    case fiveMinutes = 5
    case tenMinutes = 10

    var id: Int { rawValue }

    var displayName: String {
        switch self {
        case .none:
            return "No timer"
        case .oneMinute:
            return "1 min"
        case .twoMinutes:
            return "2 min"
        case .threeMinutes:
            return "3 min"
        case .fiveMinutes:
            return "5 min"
        case .tenMinutes:
            return "10 min"
        }
    }

    var seconds: TimeInterval {
        return TimeInterval(rawValue * 60)
    }
}
