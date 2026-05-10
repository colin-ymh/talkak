# talkak

Native macOS menu bar app that plays typing sounds locally when you press keys.

talkak is built with Swift and SwiftUI. It listens for global key down events only to trigger local sound playback, and it does not store, inspect, log, or transmit typed content.

## Download

The latest notarized build is distributed from GitHub Releases.

- Minimum macOS version: macOS 14.0
- Package: `talkak-1.0-notarized.zip`
- Install: unzip, move `talkak.app` to `/Applications`, then open it

On first launch, macOS will ask for Accessibility permission. This is required so talkak can detect key presses globally while running in the menu bar.

## Features

- Menu bar app with a lightweight SwiftUI interface
- Global key down detection using macOS Accessibility permission
- Low-latency local typing sound playback
- Enable and disable toggle
- Volume control
- Multiple built-in sound profiles
- Separate Enter key sound profile override
- Local settings persistence with `UserDefaults`
- No analytics, accounts, network calls, or cloud sync

## Privacy

talkak is not a keylogger.

- Typed characters are not stored.
- Typed characters are not printed to logs.
- Keyboard input is not transmitted.
- No analytics or tracking SDKs are included.
- All sound playback happens locally on the Mac.

The app only uses keyboard events to classify the key type, such as normal, space, enter, or backspace, then plays the matching local sound.

## Development

Requirements:

- macOS
- Xcode
- Swift / SwiftUI

Build from the command line:

```bash
xcodebuild -project talkak.xcodeproj -scheme talkak -configuration Debug -destination platform=macOS build
```

Create a Developer ID export:

```bash
xcodebuild -project talkak.xcodeproj -scheme talkak -configuration Release -destination generic/platform=macOS -archivePath /private/tmp/talkak-1.0.xcarchive archive
xcodebuild -exportArchive -archivePath /private/tmp/talkak-1.0.xcarchive -exportPath /private/tmp/talkak-release-export -exportOptionsPlist dist/ExportOptions-developer-id.plist
```

## Project Notes

- Platform: macOS only
- UI: SwiftUI and AppKit
- Keyboard events: `CGEventTap`
- Audio: `AVFoundation`
- Settings: `UserDefaults`
- Distribution: Developer ID signed and notarized

## Documentation

- [Product Spec](docs/product-spec.md)
- [Architecture](docs/architecture.md)
- [Development Plan](docs/development-plan.md)
- [Privacy Policy Draft](docs/privacy-policy-draft.md)
