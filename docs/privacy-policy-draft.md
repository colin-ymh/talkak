# talkak Privacy Policy Draft

This is a draft privacy policy for the MVP of talkak.

## Summary

talkak is a macOS menu bar app that plays local typing sounds when keys are pressed.

talkak does not store, log, or transmit typed text. Keyboard events are used only to trigger local sound playback on the user's Mac.

## Data Collection

talkak does not collect personal data.

talkak does not collect:

- Typed text
- Key history
- Documents or clipboard content
- App usage analytics
- Device identifiers for tracking
- Account information

## Keyboard Events

talkak uses macOS Accessibility permission to detect global key down events.

The app uses those events only to decide whether to play a local sound. It does not read, store, or transmit typed content.

## Local Settings

talkak stores basic settings locally with UserDefaults:

- Whether typing sounds are enabled
- Volume
- Selected sound profile

These settings stay on the user's Mac.

## Network Use

The MVP of talkak does not use network APIs.

talkak does not send keyboard input, typed content, settings, analytics, crash reports, or usage information to any server.

## Analytics and Tracking

talkak does not include analytics SDKs, tracking SDKs, advertising SDKs, or crash reporting SDKs.

## Permissions

talkak requests Accessibility permission so it can detect key press events and play typing sounds.

The permission is used only for local sound playback. Typed content is not stored or transmitted.

## Data Sharing

talkak does not share personal data because it does not collect personal data.

## Data Retention

talkak retains only local settings stored on the user's Mac. It does not retain typed text or key history.

## User Control

Users can:

- Enable or disable typing sounds.
- Change volume.
- Select a sound profile.
- Quit the app.
- Remove local settings by deleting the app's local preferences.

## MVP Limitations

This draft covers the MVP only. If future versions add new capabilities, the privacy policy must be reviewed before implementation.
