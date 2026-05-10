import AppKit
import SwiftUI

struct SettingsView: View {
    @ObservedObject var appState: AppState

    var body: some View {
        let strings = appState.strings

        Form {
            Section(strings.general) {
                Toggle(strings.enableTypingSounds, isOn: $appState.isEnabled)

                Picker(strings.languageLabel, selection: $appState.language) {
                    ForEach(AppLanguage.allCases) { language in
                        Text(language.displayName).tag(language)
                    }
                }
            }

            Section(strings.sound) {
                HStack {
                    Slider(value: $appState.volume, in: 0...1) {
                        Text(strings.volume)
                    }

                    Text("\(Int(appState.volume * 100))%")
                        .foregroundStyle(.secondary)
                        .frame(width: 44, alignment: .trailing)
                }

                Picker(strings.soundProfile, selection: $appState.selectedProfileId) {
                    ForEach(appState.soundProfiles) { profile in
                        Text(profile.name).tag(profile.id)
                    }
                }

                Picker(strings.enterSound, selection: $appState.enterSoundProfileIdOverride) {
                    Text(strings.useSelectedSound).tag(AppSettings.defaultSoundProfileIdOverride)
                    ForEach(appState.enterSoundProfiles) { profile in
                        Text(profile.name).tag(profile.id)
                    }
                }

                Button(strings.testSound) {
                    appState.playTestSound()
                }
            }

            Section(strings.privacy) {
                LabeledContent(strings.accessibility) {
                    Text(appState.isAccessibilityPermissionGranted ? strings.granted : strings.required)
                        .foregroundStyle(appState.isAccessibilityPermissionGranted ? Color.secondary : Color.orange)
                }

                Button(strings.refreshPermissionStatus) {
                    appState.refreshPermissionStatus()
                }

                if !appState.isAccessibilityPermissionGranted {
                    PermissionGuideView(strings: strings) {
                        appState.openAccessibilitySettings()
                    }
                } else {
                    Text(strings.privacySummary)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding()
        .frame(width: 420)
        .onAppear {
            appState.refreshPermissionStatus()
            NSApp.windows.first { $0.contentView?.window?.contentViewController != nil }?.title = strings.settings
        }
        .onChange(of: appState.language) { _, _ in
            NSApp.windows.first { $0.contentView?.window?.contentViewController != nil }?.title = appState.strings.settings
        }
        .onReceive(NotificationCenter.default.publisher(for: NSApplication.didBecomeActiveNotification)) { _ in
            appState.refreshPermissionStatus()
        }
    }
}
