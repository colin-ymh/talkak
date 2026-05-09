# talkak

talkak is a macOS-only menu bar app that plays local typing sounds when the user presses keys.

The app is planned as a native macOS app built with Swift and SwiftUI. It is privacy-sensitive by design: keyboard events are used only to trigger local sound playback. talkak must not store typed text, log typed text, transmit input data, or add analytics.

## MVP Scope

The initial version includes only:

- macOS menu bar app
- Global key down detection
- Low-latency local sound playback
- Enable / disable toggle
- Volume control
- Basic sound profile selection
- Accessibility permission status and guide
- UserDefaults-based local settings
- Quit action

## Out of Scope for MVP

The MVP does not include:

- App-specific profiles
- Custom sound upload
- Typing statistics
- Cloud sync
- Login system
- Payment or licensing
- App Store integration
- DMG notarization automation
- Network logging
- Analytics
- AI features

## Privacy Principles

talkak is not a keylogger.

- It must not store typed characters.
- It must not print typed characters to the console.
- It must not transmit keyboard input or typed content.
- It must not add analytics, crash reporting SDKs, cloud sync, accounts, or network APIs.
- It should request only the Accessibility permission needed to detect key down events.
- It should explain clearly that all processing happens locally on the Mac.

## Documentation

- [Product Spec](docs/product-spec.md)
- [Architecture](docs/architecture.md)
- [Development Plan](docs/development-plan.md)
- [Privacy Policy Draft](docs/privacy-policy-draft.md)
