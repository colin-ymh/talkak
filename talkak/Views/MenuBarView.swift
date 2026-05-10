import AppKit
import SwiftUI

struct MenuBarView: View {
    @ObservedObject var appState: AppState
    @Environment(\.openSettings) private var openSettings

    var body: some View {
        let strings = appState.strings

        VStack(alignment: .leading, spacing: 8) {
            Toggle(strings.typingSounds, isOn: $appState.isEnabled)

            Text("\(strings.volume) \(Int(appState.volume * 100))%")
                .foregroundStyle(.secondary)

            Menu {
                ForEach(appState.soundProfiles) { profile in
                    Button {
                        appState.selectedProfileId = profile.id
                    } label: {
                        if profile.id == appState.selectedProfileId {
                            Text("\(profile.name) (\(strings.selected))")
                        } else {
                            Text(profile.name)
                        }
                    }
                }
            } label: {
                HStack {
                    Text(strings.profile)
                    Spacer()
                    Text(appState.selectedSoundProfileName)
                        .foregroundStyle(.secondary)
                }
            }
            .disabled(!appState.isEnabled)

            if !appState.isAccessibilityPermissionGranted {
                Divider()
                PermissionGuideView(strings: strings) {
                    appState.openAccessibilitySettings()
                }
            }

            Divider()

            Button(strings.settings) {
                openSettings()
                NSApplication.shared.activate()
            }

            Button(strings.quit) {
                NSApplication.shared.terminate(nil)
            }
        }
        .padding()
        .frame(width: 280)
        .onAppear {
            appState.refreshPermissionStatus()
        }
        .onReceive(NotificationCenter.default.publisher(for: NSApplication.didBecomeActiveNotification)) { _ in
            appState.refreshPermissionStatus()
        }
    }
}
