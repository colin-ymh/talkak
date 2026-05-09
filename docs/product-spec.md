# talkak Product Spec

## Overview

talkak is a macOS-only menu bar app that plays local typing sounds when the user presses keys.

The app must be implemented as a native macOS app using Swift and SwiftUI. It should stay small, local-first, and menu-bar-first.

talkak is not a keylogger. It must use keyboard events only to trigger sound playback.

## MVP Goals

The MVP should provide:

- A menu bar app experience
- Global key down detection on macOS
- Low-latency typing sound playback
- Enable / disable control
- Volume control
- Basic sound profile selection
- Accessibility permission status and guide
- Local settings persistence with UserDefaults
- Quit action

## User Experience

The primary UI is the menu bar popover or menu. It should be minimal and direct.

The menu bar UI should include:

- Enable / disable toggle
- Volume slider
- Sound profile picker
- Accessibility permission status
- Open Settings button
- Quit button

The Settings window should include:

- General section
- Sound section
- Privacy section

The permission guide should appear only when Accessibility permission is missing or needs user action.

## Accessibility Permission

talkak requires Accessibility permission to detect global key down events.

The permission explanation shown to users must clearly state:

- Accessibility permission is required to detect key press events.
- Typed content is not stored.
- Typed content is not transmitted.
- The app works locally on the Mac.

## Functional Requirements

### Menu Bar App

- Runs primarily from the macOS menu bar.
- Provides access to all MVP controls.
- Includes a Quit action.

### Keyboard Detection

- Detects global key down events using CGEventTap.
- Uses key codes only for classification.
- Does not store characters.
- Does not inspect typed text.
- Does not save key history.

### Sound Playback

- Plays a local typing sound when a supported key down event occurs.
- Uses low-latency playback.
- Supports rapid repeated key presses.
- Applies the current volume setting.
- Supports basic sound profile selection.

### Settings

Persist with UserDefaults only:

- isEnabled
- volume
- selectedProfileId

If launch-at-login is implemented later, persist `launchAtLogin` locally as well.

## Non-Goals

Do not include these in the MVP unless explicitly requested:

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

## Privacy Requirements

- Do not store typed characters.
- Do not print typed characters to the console.
- Do not log key codes in finalized code.
- Do not transmit input data.
- Do not add analytics.
- Do not add crash reporting SDKs.
- Do not ask for unnecessary permissions.
- Only detect key down events to trigger local sound playback.
