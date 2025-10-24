import SwiftUI

enum AppTheme: String, CaseIterable {
    case light = "Light"
    case dark = "Dark"

    var colorScheme: ColorScheme {
        switch self {
        case .light: return .light
        case .dark: return .dark
        }
    }
}

class ThemeManager: ObservableObject {
    @AppStorage("selectedTheme") var selectedTheme: String = AppTheme.light.rawValue

    var currentTheme: AppTheme {
        AppTheme(rawValue: selectedTheme) ?? .light
    }

    // Background gradient colors
    var backgroundColors: [Color] {
        switch currentTheme {
        case .light:
            return [
                Color(red: 1.0, green: 0.85, blue: 0.95),  // Light pink
                Color(red: 0.95, green: 0.85, blue: 1.0),  // Light purple
                Color(red: 1.0, green: 0.9, blue: 0.95)    // Very light pink
            ]
        case .dark:
            return [
                Color(red: 0.2, green: 0.1, blue: 0.15),   // Dark pink
                Color(red: 0.15, green: 0.1, blue: 0.2),   // Dark purple
                Color(red: 0.2, green: 0.12, blue: 0.15)   // Dark pink
            ]
        }
    }

    // Card background color
    var cardBackground: Color {
        switch currentTheme {
        case .light:
            return Color.white.opacity(0.5)
        case .dark:
            return Color.white.opacity(0.1)
        }
    }

    // Strong card background
    var strongCardBackground: Color {
        switch currentTheme {
        case .light:
            return Color.white.opacity(0.6)
        case .dark:
            return Color.white.opacity(0.15)
        }
    }

    // Primary gradient (for buttons, text)
    var primaryGradient: LinearGradient {
        LinearGradient(
            colors: [Color.pink, Color.purple.opacity(0.8)],
            startPoint: .leading,
            endPoint: .trailing
        )
    }

    // Selected pattern background
    var selectedPatternBackground: LinearGradient {
        switch currentTheme {
        case .light:
            return LinearGradient(
                colors: [Color.pink.opacity(0.3), Color.purple.opacity(0.2)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .dark:
            return LinearGradient(
                colors: [Color.pink.opacity(0.4), Color.purple.opacity(0.3)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
    }

    // Unselected pattern background
    var unselectedPatternBackground: LinearGradient {
        switch currentTheme {
        case .light:
            return LinearGradient(
                colors: [Color.white.opacity(0.5)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .dark:
            return LinearGradient(
                colors: [Color.white.opacity(0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
    }

    // Main button gradient
    var mainButtonGradient: (isActive: Bool) -> LinearGradient = { isActive in
        LinearGradient(
            colors: isActive ?
                [Color.pink.opacity(0.9), Color.purple.opacity(0.8)] :
                [Color.pink, Color.purple.opacity(0.8)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}
