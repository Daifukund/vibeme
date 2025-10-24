# VibeMe: Massage & Relaxation

A minimal, offline iOS app that transforms your iPhone's vibration motor into a controllable haptic experience for relaxation, stress relief, and muscle massage.

## Features

- **5 Vibration Patterns**: Continuous, Pulse, Wave, Heartbeat, and Random
- **Intensity Control**: Adjustable slider (10-100%)
- **Timer**: Optional auto-stop timer (1-10 minutes)
- **Lock Mode**: Prevent accidental stops during use
- **Offline**: Works completely offline, no internet required
- **Privacy**: No data collection, no analytics, no signup

## Tech Stack

- Swift
- SwiftUI
- CoreHaptics

## Setup Instructions

### Option 1: Create Xcode Project from Source Files

1. Open Xcode
2. Create a new iOS App project:
   - Choose "iOS" → "App"
   - Product Name: `VibeMe`
   - Interface: SwiftUI
   - Life Cycle: SwiftUI App
   - Language: Swift
   - Minimum iOS: 15.0
3. Delete the default `ContentView.swift` and `VibeMeApp.swift` files
4. Copy all files from `Sources/VibeMe/` into your Xcode project:
   - `VibeMeApp.swift`
   - `Models/` folder
   - `Views/` folder
   - `ViewModels/` folder
   - `Services/` folder
5. Copy `Info.plist` to your project (or merge with existing one)
6. Configure project settings:
   - Set Bundle Identifier: `com.vibeme.app`
   - Set Display Name: `VibeMe`
   - Enable only Portrait orientation
   - Set Deployment Target to iOS 15.0+

### Option 2: Use Swift Package

The project includes a `Package.swift` file, but note that CoreHaptics requires a full iOS app target to work properly (not just a Swift Package). Use Option 1 for full functionality.

## Testing

**IMPORTANT**: CoreHaptics does NOT work in the iOS Simulator. You MUST test on a physical iPhone device.

To test:
1. Connect your iPhone to your Mac
2. Select your iPhone as the build target in Xcode
3. Build and run (⌘R)
4. Test all vibration patterns and features on the device

## Project Structure

```
Sources/VibeMe/
├── VibeMeApp.swift                    # App entry point
├── Models/
│   ├── VibrationPattern.swift         # Pattern definitions & haptic events
│   └── TimerDuration.swift            # Timer options
├── Views/
│   └── ContentView.swift              # Main UI
├── ViewModels/
│   └── VibrationViewModel.swift       # State management
└── Services/
    └── HapticEngine.swift             # CoreHaptics controller
```

## Key Implementation Details

### Vibration Patterns

Each pattern creates unique haptic events:
- **Continuous**: Steady vibration using `CHHapticEvent` with continuous type
- **Pulse**: Rhythmic transient events (0.5s intervals)
- **Wave**: Varying intensity with sinusoidal pattern
- **Heartbeat**: Two-beat pattern (lub-dub) every 0.8s
- **Random**: Randomized intensity and timing

### Looping Mechanism

CoreHaptics doesn't natively support infinite loops, so the app uses a 2-second pattern that restarts via a `Timer` to create continuous vibration.

### Intensity Control

Intensity updates are sent to the running haptic player using `CHHapticDynamicParameter` for real-time adjustment without restarting the pattern.

## App Store Submission

When ready to submit:

1. **App Name**: VibeMe: Massage & Relaxation
2. **Subtitle**: Soothing vibration therapy for stress & muscle relief
3. **Category**: Health & Fitness
4. **Keywords**: relax, vibration, stress, massage, haptic, calm, therapy
5. **Privacy**: Select "No" for all data collection questions
6. **Screenshots**: Focus on relaxation, stress relief, and wellness use cases

## Design

- **Color Scheme**: Pink primary color with soft pastel gradients
- **UI Style**: Minimalist, clean, calming
- **Target Audience**: Wellness and health-conscious users

## License

All rights reserved.
