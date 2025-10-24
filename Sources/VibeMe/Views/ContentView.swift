import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = VibrationViewModel()
    @EnvironmentObject var themeManager: ThemeManager
    @State private var showSettings = false

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: themeManager.backgroundColors,
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 30) {
                    // Header with settings button
                    ZStack {
                        VStack(spacing: 8) {
                            Text("VibeMe")
                                .font(.system(size: 40, weight: .bold, design: .rounded))
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [Color.pink, Color.purple.opacity(0.8)],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )

                            Text("Relax & Unwind")
                                .font(.system(size: 18, weight: .medium))
                                .foregroundColor(.secondary)
                        }

                        HStack {
                            Spacer()
                            Button(action: { showSettings = true }) {
                                Image(systemName: "gearshape.fill")
                                    .font(.system(size: 22))
                                    .foregroundColor(.pink)
                                    .padding(12)
                                    .background(themeManager.cardBackground)
                                    .clipShape(Circle())
                            }
                        }
                        .padding(.horizontal)
                    }
                    .padding(.top, 40)

                    // Pattern selector
                    PatternSelectorView(
                        selectedPattern: $viewModel.selectedPattern,
                        isVibrating: viewModel.isVibrating,
                        isLocked: viewModel.isLocked,
                        onPatternChange: { pattern in
                            viewModel.updatePattern(pattern)
                        }
                    )
                    .environmentObject(themeManager)

                    // Intensity control
                    IntensityControlView(
                        intensity: $viewModel.intensity,
                        isLocked: viewModel.isLocked,
                        onChange: { value in
                            viewModel.updateIntensity(value)
                        }
                    )
                    .environmentObject(themeManager)

                    // Timer display (when running)
                    if viewModel.showRemainingTime {
                        TimerDisplayView(remainingTime: viewModel.formattedRemainingTime)
                            .environmentObject(themeManager)
                    }

                    // Main control button
                    MainControlButton(
                        isVibrating: viewModel.isVibrating,
                        isLocked: viewModel.isLocked,
                        action: {
                            if !viewModel.isLocked {
                                viewModel.toggleVibration()
                            }
                        }
                    )
                    .environmentObject(themeManager)

                    // Timer and Lock controls
                    HStack(spacing: 20) {
                        TimerButton(
                            selectedTimer: viewModel.selectedTimer,
                            isLocked: viewModel.isLocked || viewModel.isVibrating,
                            action: {
                                viewModel.showTimerPicker = true
                            }
                        )
                        .environmentObject(themeManager)

                        LockButton(
                            isLocked: viewModel.isLocked,
                            isVibrating: viewModel.isVibrating,
                            action: {
                                viewModel.toggleLock()
                            }
                        )
                        .environmentObject(themeManager)
                    }
                    .padding(.horizontal)

                    Spacer(minLength: 40)
                }
                .padding()
            }
        }
        .sheet(isPresented: $viewModel.showTimerPicker) {
            TimerPickerView(
                selectedTimer: $viewModel.selectedTimer,
                onSelect: { duration in
                    viewModel.setTimer(duration)
                }
            )
        }
        .sheet(isPresented: $showSettings) {
            SettingsView()
                .environmentObject(themeManager)
        }
    }
}

// MARK: - Pattern Selector
struct PatternSelectorView: View {
    @Binding var selectedPattern: VibrationPattern
    let isVibrating: Bool
    let isLocked: Bool
    let onPatternChange: (VibrationPattern) -> Void
    @EnvironmentObject var themeManager: ThemeManager

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Pattern")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.secondary)
                .padding(.horizontal, 8)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(VibrationPattern.allCases) { pattern in
                        PatternButton(
                            pattern: pattern,
                            isSelected: selectedPattern == pattern,
                            isDisabled: isLocked && isVibrating,
                            action: {
                                if !isLocked || !isVibrating {
                                    selectedPattern = pattern
                                    onPatternChange(pattern)
                                }
                            }
                        )
                        .environmentObject(themeManager)
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}

struct PatternButton: View {
    let pattern: VibrationPattern
    let isSelected: Bool
    let isDisabled: Bool
    let action: () -> Void
    @EnvironmentObject var themeManager: ThemeManager

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: pattern.icon)
                    .font(.system(size: 24))
                    .frame(width: 50, height: 50)
                    .background(
                        isSelected ?
                        themeManager.selectedPatternBackground :
                        themeManager.unselectedPatternBackground
                    )
                    .cornerRadius(12)

                Text(pattern.rawValue)
                    .font(.system(size: 12, weight: .medium))
            }
            .foregroundColor(isSelected ? .pink : .secondary)
        }
        .disabled(isDisabled)
        .opacity(isDisabled ? 0.5 : 1.0)
    }
}

// MARK: - Intensity Control
struct IntensityControlView: View {
    @Binding var intensity: Double
    let isLocked: Bool
    let onChange: (Double) -> Void
    @EnvironmentObject var themeManager: ThemeManager

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Intensity")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.secondary)

                Spacer()

                Text("\(Int(intensity * 100))%")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.pink)
            }
            .padding(.horizontal, 8)

            Slider(value: $intensity, in: 0.1...1.0, step: 0.05)
                .tint(
                    LinearGradient(
                        colors: [Color.pink, Color.purple.opacity(0.8)],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .disabled(isLocked)
                .onChange(of: intensity) { newValue in
                    onChange(newValue)
                }
        }
        .padding()
        .background(themeManager.cardBackground)
        .cornerRadius(20)
        .padding(.horizontal)
    }
}

// MARK: - Timer Display
struct TimerDisplayView: View {
    let remainingTime: String
    @EnvironmentObject var themeManager: ThemeManager

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "timer")
                .font(.system(size: 20))

            Text(remainingTime)
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .monospacedDigit()
        }
        .foregroundStyle(themeManager.primaryGradient)
        .padding()
        .background(themeManager.cardBackground)
        .cornerRadius(16)
    }
}

// MARK: - Main Control Button
struct MainControlButton: View {
    let isVibrating: Bool
    let isLocked: Bool
    let action: () -> Void
    @EnvironmentObject var themeManager: ThemeManager

    var body: some View {
        Button(action: action) {
            VStack(spacing: 12) {
                Image(systemName: isVibrating ? "stop.circle.fill" : "play.circle.fill")
                    .font(.system(size: 60))

                Text(isVibrating ? "Stop" : "Start")
                    .font(.system(size: 24, weight: .bold))

                if isLocked && isVibrating {
                    Text("Unlock to stop")
                        .font(.system(size: 14, weight: .medium))
                        .opacity(0.7)
                }
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 180)
            .background(themeManager.mainButtonGradient(isVibrating))
            .cornerRadius(30)
            .shadow(color: Color.pink.opacity(0.4), radius: 20, x: 0, y: 10)
        }
        .padding(.horizontal, 40)
        .disabled(isLocked && isVibrating)
        .opacity(isLocked && isVibrating ? 0.7 : 1.0)
    }
}

// MARK: - Timer Button
struct TimerButton: View {
    let selectedTimer: TimerDuration
    let isLocked: Bool
    let action: () -> Void
    @EnvironmentObject var themeManager: ThemeManager

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: "timer")
                    .font(.system(size: 24))

                Text(selectedTimer.displayName)
                    .font(.system(size: 14, weight: .medium))
            }
            .foregroundColor(selectedTimer == .none ? .secondary : .pink)
            .frame(maxWidth: .infinity)
            .frame(height: 80)
            .background(themeManager.strongCardBackground)
            .cornerRadius(20)
        }
        .disabled(isLocked)
        .opacity(isLocked ? 0.5 : 1.0)
    }
}

// MARK: - Lock Button
struct LockButton: View {
    let isLocked: Bool
    let isVibrating: Bool
    let action: () -> Void
    @EnvironmentObject var themeManager: ThemeManager

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: isLocked ? "lock.fill" : "lock.open.fill")
                    .font(.system(size: 24))

                Text(isLocked ? "Locked" : "Unlocked")
                    .font(.system(size: 14, weight: .medium))
            }
            .foregroundColor(isLocked ? .pink : .secondary)
            .frame(maxWidth: .infinity)
            .frame(height: 80)
            .background(themeManager.strongCardBackground)
            .cornerRadius(20)
        }
        .disabled(!isVibrating)
        .opacity(isVibrating ? 1.0 : 0.5)
    }
}

// MARK: - Timer Picker Sheet
struct TimerPickerView: View {
    @Binding var selectedTimer: TimerDuration
    @Environment(\.dismiss) var dismiss
    let onSelect: (TimerDuration) -> Void

    var body: some View {
        NavigationView {
            List {
                ForEach(TimerDuration.allCases) { duration in
                    Button(action: {
                        selectedTimer = duration
                        onSelect(duration)
                        dismiss()
                    }) {
                        HStack {
                            Text(duration.displayName)
                                .foregroundColor(.primary)

                            Spacer()

                            if selectedTimer == duration {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.pink)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Set Timer")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(ThemeManager())
}
