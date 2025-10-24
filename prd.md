# PRD: VibeMe App MVP

## Overview

### Goal
Minimal offline mobile app that transforms the phone's vibration motor into a controllable haptic experience for relaxation, stress relief, or muscle massage.

*Internally: The app can also be used for discreet personal pleasure, but this is never mentioned explicitly in the UI.*

### Platform
iOS

### Monetization
Free MVP

### Offline
Fully offline (no signup, no analytics)

---

## Core Features

### Vibration Modes
Users can choose between several vibration patterns:
- Continuous
- Pulse
- Wave
- Heartbeat
- Random

### Intensity Control
Slider to adjust vibration intensity (using available haptics APIs)

### Timer
Optional timer (1-10 minutes) to auto-stop the vibration

### Quick Start Button
Large central "Start/Stop" button for immediate use

### Lock Button
Possible to lock the vibration (so user will not turn it off by mistake)

### Offline Use
Works with no internet (no permissions needed)

---

## Design & UX

### UI Mood
Soft, pastel gradients, minimalist
- **Main color**: Pink (focus for women)

### Haptics
Use CoreHaptics for smooth vibration simulation (iOS)

### Icon & Branding
Calm and wellness-oriented

---

## App Store Strategy

- **Name**: VibeMe: Massage & Relaxation
- **Subtitle**: Soothing vibration therapy for stress & muscle relief
- **Keywords**: relax, vibration, stress, massage, haptic, calm, therapy
- **Screenshots**: Focus on relaxation, stress relief, wellness
- **Category**: Health & Fitness
- **Privacy**: No data collection

---

## MVP Scope

- 5 vibration patterns
- On/off + intensity slider
- Timer
- Offline operation

---

## Tech Stack

- Swift/SwiftUI
- CoreHaptics

---

## How to Make the iPhone Vibrate

### Implementation Options

1. **CoreHaptics with looping tricks**
2. **Low-frequency audio vibration**
3. **Private API** (use with caution - may violate App Store guidelines)
