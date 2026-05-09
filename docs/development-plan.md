# talkak Development Plan

## Guiding Principles

- Build the MVP only.
- Keep the app native to macOS with Swift and SwiftUI.
- Keep the menu bar experience first.
- Keep keyboard handling minimal and privacy-preserving.
- Use local settings only.
- Do not add network features, analytics, accounts, or external backends.

## Phase 1: Project Skeleton

Goal: Create the native macOS app structure without implementing extra product scope.

Tasks:

- Create the Swift/SwiftUI macOS app project.
- Add the conceptual folders from the architecture document.
- Configure the app as menu-bar-first.
- Add placeholder local sound resources if needed for development.

Exit criteria:

- App builds.
- App launches.
- No keyboard event handling exists beyond MVP needs.
- No network, analytics, or account dependencies exist.

## Phase 2: Settings Foundation

Goal: Add local state and persistence.

Tasks:

- Define app settings for enabled state, volume, and selected profile.
- Implement UserDefaults-based SettingsStore.
- Wire settings into AppState.

Exit criteria:

- Settings persist after restart.
- Only MVP settings are stored.
- No typed content or key history is stored.

## Phase 3: Menu Bar UI

Goal: Provide core controls from the menu bar.

Tasks:

- Add menu bar item.
- Add enable / disable toggle.
- Add volume slider.
- Add basic sound profile picker.
- Add Accessibility permission status.
- Add Open Settings button.
- Add Quit button.

Exit criteria:

- User can control MVP behavior from the menu bar.
- UI remains minimal.
- No onboarding or marketing screens are added.

## Phase 4: Accessibility Permission Guide

Goal: Explain permission requirements clearly and safely.

Tasks:

- Detect Accessibility permission status.
- Show a permission guide only when permission is missing.
- Explain that permission is required to detect key press events.
- State that typed content is not stored or transmitted.
- State that talkak works locally on the Mac.

Exit criteria:

- Missing permission is handled gracefully.
- Permission copy follows the privacy requirements.

## Phase 5: Keyboard Event Detection

Goal: Detect global key down events without collecting typed content.

Tasks:

- Implement CGEventTap for key down events.
- Classify key codes into normal, space, enter, backspace, and ignored.
- Trigger sound playback only when enabled.
- Avoid logging typed content or finalized key code debug logs.

Exit criteria:

- Global key down events trigger only local sound playback.
- Ignored keys do not trigger sound.
- No typed content is stored, logged, or transmitted.

## Phase 6: Sound Playback

Goal: Play low-latency local sounds.

Tasks:

- Add bundled sound profiles.
- Preload sound files.
- Use AVFoundation / AVAudioPlayer.
- Support rapid repeated playback with a small player pool if needed.
- Apply volume changes.

Exit criteria:

- Key presses trigger sound with low latency.
- Volume changes affect playback.
- Selected sound profile changes playback.

## Phase 7: Settings Window

Goal: Provide a simple settings window for MVP controls and privacy information.

Tasks:

- Add General section.
- Add Sound section.
- Add Privacy section.
- Reuse the same settings state as the menu bar UI.

Exit criteria:

- Settings window exposes MVP settings.
- Privacy section clearly explains local-only behavior.

## Verification Checklist

For each meaningful implementation change, verify:

- App builds in Xcode.
- Menu bar item appears.
- Enable / disable state works.
- Accessibility permission missing state is handled.
- Key press triggers sound only when enabled.
- Volume changes affect playback.
- Settings persist after restart.
- No typed content is logged.
- No network calls are added.
