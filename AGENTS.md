# AGENTS.md

## Project Overview

This project is **talkak**, a macOS-only menu bar app that plays typing sounds when the user presses keys.

The app must be implemented as a native macOS app using Swift and SwiftUI.

Core goals:
- Detect global key down events on macOS.
- Play low-latency typing sounds.
- Run as a menu bar app.
- Provide simple controls for enable/disable, volume, and sound profile.
- Request and explain Accessibility permission clearly.
- Never store, log, or transmit typed text.

This is not a keylogger. The app must only use keyboard events to trigger local sound playback.

---

## Tech Stack

Use:
- Swift
- SwiftUI
- AppKit where needed
- CGEventTap for global keyboard event detection
- AVFoundation / AVAudioPlayer for sound playback
- UserDefaults for local settings
- ServiceManagement if launch-at-login is implemented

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

---

## Product Scope

### MVP Features

Implement only these features first:

1. Menu bar app
2. Global key down detection
3. Sound playback on key down
4. Enable / disable toggle
5. Volume control
6. Basic sound profile selection
7. Accessibility permission status and guide
8. Local settings persistence with UserDefaults
9. Quit app action

### Out of Scope for MVP

Do not implement these unless explicitly requested:

- App-specific profiles
- Custom sound upload
- Typing statistics
- Cloud sync
- Login system
- Payment or licensing
- App Store integration
- DMG notarization automation
- Apple Silicon accelerometer typing-strength detection
- AI features
- Background music
- Network-based error logging

---

## Privacy Rules

The app must follow these rules strictly:

- Do not store typed characters.
- Do not print typed characters to the console.
- Do not log key codes unless required for debugging, and remove debug logs before finalizing.
- Do not transmit any input data over the network.
- Do not add analytics.
- Do not add crash reporting SDKs.
- Do not ask for unnecessary permissions.
- Only detect key down events to trigger local sound playback.

Permission explanation shown to users must clearly state:
- Accessibility permission is required to detect key press events.
- Typed content is not stored.
- Typed content is not transmitted.
- The app works locally on the Mac.

---

## Architecture

Organize the code into clear modules:

talkak/
├── App/
│   ├── TalkakApp.swift
│   ├── AppDelegate.swift
│   ├── MenuBarManager.swift
│   └── AppState.swift
│
├── Core/
│   ├── Keyboard/
│   │   ├── KeyboardEventManager.swift
│   │   ├── KeyClassifier.swift
│   │   └── KeyType.swift
│   │
│   ├── Audio/
│   │   ├── SoundPlayer.swift
│   │   ├── SoundProfile.swift
│   │   └── SoundProfileManager.swift
│   │
│   └── Permission/
│       ├── AccessibilityPermissionManager.swift
│       └── LaunchAtLoginManager.swift
│
├── Settings/
│   ├── AppSettings.swift
│   ├── SettingsStore.swift
│   └── SettingsViewModel.swift
│
├── Views/
│   ├── MenuBarView.swift
│   ├── SettingsView.swift
│   ├── PermissionGuideView.swift
│   └── Components/
│
├── Resources/
│   └── Sounds/
│
└── Utils/
└── Logger.swift

If the actual Xcode structure differs, keep the same conceptual separation.

---

## Implementation Principles

### KeyboardEventManager

Responsibilities:
- Check Accessibility permission.
- Create and manage CGEventTap.
- Listen to keyDown events.
- Classify key type.
- Notify SoundPlayer or AppState without storing typed content.

Do not:
- Store characters.
- Save key history.
- Add text inspection features.
- Implement shortcut recording unless explicitly requested.

### KeyClassifier

Classify keys into:

- normal
- space
- enter
- backspace
- ignored

Use key codes only for classification.

### SoundPlayer

Responsibilities:
- Preload sound files.
- Play sound with minimal latency.
- Support repeated rapid playback.
- Apply volume setting.
- Support multiple sound profiles later.

Use a small pool of AVAudioPlayer instances if needed to allow overlapping sounds.

### SettingsStore

Use UserDefaults only.

Persist:
- isEnabled
- volume
- selectedProfileId
- launchAtLogin if implemented

### UI

The app should be simple and menu-bar-first.

Menu bar UI should include:
- Enable / disable toggle
- Volume slider
- Sound profile picker
- Accessibility permission status
- Open Settings button
- Quit button

Settings window should include:
- General section
- Sound section
- Privacy section

---

## UX Rules

Keep UI minimal.

Do not add unnecessary onboarding screens.

Show permission guide only when Accessibility permission is missing.

Use clear privacy wording.

Avoid marketing-style copy inside the app.

---

## Development Workflow

When asked to implement a feature:

1. First inspect the current project structure.
2. Identify the smallest safe change.
3. Explain the files you will modify.
4. Implement the change.
5. Build the project if possible.
6. Fix compile errors.
7. Summarize what changed and what remains.

Do not rewrite large parts of the project unless necessary.

Do not introduce new dependencies without explaining why.

Do not change project architecture without explicit approval.

---

## Testing Checklist

For each meaningful change, verify:

- App builds in Xcode.
- Menu bar item appears.
- Enable / disable state works.
- Accessibility permission missing state is handled.
- Key press triggers sound only when enabled.
- Volume changes affect playback.
- Settings persist after restart.
- No typed content is logged.
- No network calls are added.

---

## Code Style

- Use clear Swift names.
- Keep files small.
- Prefer dependency injection where simple.
- Avoid over-engineering.
- Use comments only where behavior is not obvious.
- Keep user-facing strings centralized if practical.
- Handle permission and event tap failures gracefully.

---

## Important Constraints

This app is privacy-sensitive.

Any code that reads keyboard events must be minimal and transparent.

If a requested change could make the app behave like a keylogger, stop and ask for confirmation or propose a safer alternative.

Do not implement features that record typed content.
Do not implement features that send keyboard data anywhere.
