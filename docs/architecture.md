# talkak Architecture

## Platform

talkak is a macOS-only native app.

Use:

- Swift
- SwiftUI
- AppKit where needed
- CGEventTap for global keyboard event detection
- AVFoundation / AVAudioPlayer for sound playback
- UserDefaults for local settings
- ServiceManagement only if launch-at-login is implemented later

Do not use:

- Electron
- Tauri
- React Native
- WebView
- External backend
- Network APIs
- Analytics SDKs
- Cloud sync
- User accounts

## Conceptual Structure

If the actual Xcode structure differs later, keep this conceptual separation:

```text
talkak/
├── App/
│   ├── TalkakApp.swift
│   ├── AppDelegate.swift
│   ├── MenuBarManager.swift
│   └── AppState.swift
├── Core/
│   ├── Keyboard/
│   │   ├── KeyboardEventManager.swift
│   │   ├── KeyClassifier.swift
│   │   └── KeyType.swift
│   ├── Audio/
│   │   ├── SoundPlayer.swift
│   │   ├── SoundProfile.swift
│   │   └── SoundProfileManager.swift
│   └── Permission/
│       ├── AccessibilityPermissionManager.swift
│       └── LaunchAtLoginManager.swift
├── Settings/
│   ├── AppSettings.swift
│   ├── SettingsStore.swift
│   └── SettingsViewModel.swift
├── Views/
│   ├── MenuBarView.swift
│   ├── SettingsView.swift
│   ├── PermissionGuideView.swift
│   └── Components/
├── Resources/
│   └── Sounds/
└── Utils/
    └── Logger.swift
```

## Core Components

### AppState

Owns the app-level state needed by the menu bar UI, keyboard event handling, permissions, audio, and settings.

State should include:

- isEnabled
- volume
- selectedProfileId
- Accessibility permission status

### KeyboardEventManager

Responsibilities:

- Check Accessibility permission before starting event capture.
- Create and manage the CGEventTap.
- Listen only for key down events.
- Classify key type using key codes.
- Notify sound playback or app state without storing typed content.

Restrictions:

- Do not store characters.
- Do not inspect text content.
- Do not save key history.
- Do not implement shortcut recording unless explicitly requested.
- Do not log key codes in finalized code.

### KeyClassifier

Classifies key codes into:

- normal
- space
- enter
- backspace
- ignored

Classification must use key codes only.

### SoundPlayer

Responsibilities:

- Preload local sound files.
- Play sounds with minimal latency.
- Support rapid repeated playback.
- Apply the volume setting.
- Support multiple sound profiles.

A small pool of AVAudioPlayer instances may be used to allow overlapping sounds.

### SoundProfileManager

Provides the list of built-in MVP sound profiles and resolves the selected profile to local bundled sound assets.

### AccessibilityPermissionManager

Responsibilities:

- Report whether Accessibility permission is granted.
- Trigger or guide the system permission flow where appropriate.
- Provide clear privacy wording for the UI.

### SettingsStore

Uses UserDefaults only.

Persist:

- isEnabled
- volume
- selectedProfileId

No typed content, key history, analytics identifiers, or network-related state should be stored.

## Data Flow

1. User presses a key.
2. CGEventTap receives a key down event if Accessibility permission is granted.
3. KeyboardEventManager classifies the key code.
4. Ignored keys do nothing.
5. Supported key types trigger SoundPlayer when the app is enabled.
6. SoundPlayer plays a local bundled sound with the configured volume and profile.

Typed content is never read, stored, logged, or transmitted.

## Privacy Boundary

The keyboard event layer is the most sensitive part of the app. It must remain small and transparent.

Allowed:

- Observing key down events
- Reading key codes for classification
- Triggering local sound playback

Not allowed:

- Reading typed text
- Storing typed characters
- Maintaining key history
- Sending input data over the network
- Adding analytics or crash reporting SDKs
