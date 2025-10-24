# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**VibeMe** is a minimal, offline iOS app that provides controllable haptic experiences for relaxation, stress relief, and muscle massage. The app uses the iPhone's vibration motor via CoreHaptics to create various vibration patterns.

**Key Constraints:**
- Fully offline (no network, no analytics, no signup)
- No data collection (App Store privacy: none)
- Target audience: wellness/health & fitness users
- Brand: calm, wellness-oriented with soft pink pastel gradients

## Architecture

This is a SwiftUI-based iOS app with the following structure:

### Core Components
- **Vibration Engine**: CoreHaptics-based system managing 5 patterns (Continuous, Pulse, Wave, Heartbeat, Random)
- **UI Layer**: SwiftUI with minimalist design, pink pastel theme
- **State Management**: Local state only (no persistence needed for MVP)
- **Timer System**: Auto-stop functionality (1-10 minutes)

### Haptics Implementation
The app uses **CoreHaptics** for vibration control. Key considerations:
- CoreHaptics requires looping patterns for continuous vibration
- Intensity control maps to haptic parameters (sharpness and intensity)
- Alternative approaches: low-frequency audio vibration (if CoreHaptics limitations arise)
- **Avoid Private APIs** for App Store compliance

## Development Commands

### Build and Run
```bash
# Open Xcode project
open VibeMe.xcodeproj

# Build from command line (if using xcodebuild)
xcodebuild -project VibeMe.xcodeproj -scheme VibeMe -configuration Debug build

# Run tests
xcodebuild test -project VibeMe.xcodeproj -scheme VibeMe -destination 'platform=iOS Simulator,name=iPhone 15'
```

### Code Formatting
Ensure code follows Swift conventions and SwiftUI best practices.

## Key Features to Implement

1. **Vibration Patterns**: Implement 5 distinct haptic patterns using CHHapticPattern
2. **Intensity Slider**: Control haptic intensity (0-100%) via CHHapticDynamicParameter
3. **Timer**: CountdownTimer with auto-stop (1-10 min range)
4. **Lock Mode**: Prevent accidental stops during active vibration
5. **Start/Stop Control**: Large, accessible central button

## Design Requirements

- **Color Palette**: Pink primary color, soft pastel gradients
- **Typography**: Minimalist, clean fonts
- **UI Elements**: Large touch targets, simple controls
- **Accessibility**: VoiceOver support, haptic feedback for UI interactions

## App Store Positioning

- **Name**: VibeMe: Massage & Relaxation
- **Category**: Health & Fitness
- **Keywords**: relax, vibration, stress, massage, haptic, calm, therapy
- All marketing materials and UI copy focus on wellness, stress relief, and relaxation (never explicit personal pleasure references)

## Technical Notes

- Minimum iOS version: Target iOS 15+ for CoreHaptics stability
- Device support: iPhone only (requires vibration motor)
- Testing: Must test on physical device (Simulator doesn't support haptics)
- Permissions: None required (offline app)
