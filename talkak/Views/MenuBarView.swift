import SwiftUI

struct MenuBarView: View {
    @ObservedObject var appState: AppState

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Toggle("Enabled", isOn: $appState.isEnabled)

            Slider(value: $appState.volume, in: 0...1) {
                Text("Volume")
            }

            Picker("Sound Profile", selection: $appState.selectedProfileId) {
                ForEach(SoundProfileManager.default.profiles) { profile in
                    Text(profile.name).tag(profile.id)
                }
            }

            Text(appState.isAccessibilityPermissionGranted ? "Accessibility permission granted" : "Accessibility permission required")
                .font(.footnote)
        }
        .padding()
        .frame(width: 260)
    }
}
