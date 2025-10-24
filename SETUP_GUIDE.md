# VibeMe - Xcode Setup Guide

Follow these steps to create an Xcode project and import the VibeMe source code.

## Step 1: Create New Xcode Project

1. Open Xcode
2. Select **File → New → Project**
3. Choose **iOS → App**
4. Click **Next**

## Step 2: Configure Project

Fill in the following details:

- **Product Name**: `VibeMe`
- **Team**: Select your Apple Developer team (or None for local testing)
- **Organization Identifier**: `com.vibeme` (or your own)
- **Bundle Identifier**: Will auto-generate as `com.vibeme.VibeMe`
- **Interface**: **SwiftUI**
- **Life Cycle**: **SwiftUI App**
- **Language**: **Swift**
- **Include Tests**: ✓ (optional)

Click **Next** and save the project in a location of your choice (NOT in this folder to avoid conflicts).

## Step 3: Set Deployment Target

1. Select the project in the Navigator (top item)
2. In **General** tab, set **Minimum Deployments** to **iOS 15.0**

## Step 4: Delete Default Files

In the Xcode project navigator, delete these files (Move to Trash):
- `ContentView.swift`
- `VibeMeApp.swift`

## Step 5: Add Source Files

### Option A: Drag and Drop
1. In Finder, navigate to this project's `Sources/VibeMe/` folder
2. Drag all folders and files into your Xcode project
3. When prompted:
   - ✓ **Copy items if needed**
   - ✓ **Create groups**
   - Select your app target
   - Click **Finish**

### Option B: Add Files Manually
1. Right-click on the VibeMe folder in Xcode
2. Select **Add Files to "VibeMe"...**
3. Navigate to `Sources/VibeMe/`
4. Select all files and folders
5. Ensure **Copy items if needed** is checked
6. Click **Add**

## Step 6: Verify File Structure

Your Xcode project should now have this structure:

```
VibeMe/
├── VibeMeApp.swift
├── Models/
│   ├── VibrationPattern.swift
│   └── TimerDuration.swift
├── Views/
│   └── ContentView.swift
├── ViewModels/
│   └── VibrationViewModel.swift
├── Services/
│   └── HapticEngine.swift
└── Assets.xcassets/
```

## Step 7: Configure Info.plist (Optional)

The project should work with default settings, but you can customize:

1. Select **Info** tab in project settings
2. Verify these settings:
   - **Bundle Display Name**: `VibeMe`
   - **Supported Interface Orientations**: Portrait only

## Step 8: Build and Test

### Test on Simulator (Limited)
1. Select iPhone simulator from device menu
2. Press **⌘R** to build and run
3. Note: Haptics won't work in simulator!

### Test on Physical Device (Required for Haptics)
1. Connect your iPhone via USB
2. Select your iPhone from device menu
3. If prompted, trust the developer profile on your iPhone
4. Press **⌘R** to build and run
5. Test all vibration features on the device

## Step 9: Configure Signing (For Device Testing)

1. Select project in Navigator
2. Select **Signing & Capabilities** tab
3. Under **Signing**, check **Automatically manage signing**
4. Select your **Team**
5. Xcode will automatically generate a provisioning profile

## Troubleshooting

### "Failed to create provisioning profile"
- Ensure you're signed in to Xcode with your Apple ID
- Go to **Xcode → Preferences → Accounts** and sign in
- For free accounts, you can test on your own devices

### "Haptics not working"
- Haptics only work on physical devices
- Ensure you're testing on an actual iPhone (not simulator)
- Check that your iPhone model supports haptics

### "Build failed"
- Clean build folder: **Product → Clean Build Folder** (⇧⌘K)
- Check that all files are added to the target
- Verify iOS deployment target is 15.0+

## Next Steps

Once the app is running:
1. Test all 5 vibration patterns
2. Verify intensity slider works
3. Test timer functionality (try 1-minute timer)
4. Test lock mode while vibrating
5. Ensure UI looks good (pink gradients, smooth animations)

## App Store Preparation (Future)

When ready to publish:
1. Set up app icons in `Assets.xcassets`
2. Create screenshots on various iPhone sizes
3. Update Bundle ID to your registered App ID
4. Configure App Store Connect listing
5. Submit for review

---

**Need Help?** Refer to `README.md` for project details or `CLAUDE.md` for architecture overview.
