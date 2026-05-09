import SwiftUI

struct SettingsView: View {
    @StateObject private var viewModel = SettingsViewModel()

    var body: some View {
        Form {
            Section("General") {
                Toggle("Enabled", isOn: $viewModel.isEnabled)
            }

            Section("Sound") {
                Slider(value: $viewModel.volume, in: 0...1) {
                    Text("Volume")
                }

                Picker("Sound Profile", selection: $viewModel.selectedProfileId) {
                    ForEach(SoundProfileManager.default.profiles) { profile in
                        Text(profile.name).tag(profile.id)
                    }
                }
            }

            Section("Privacy") {
                Text("Accessibility permission is used only to detect key press events. Typed content is not stored or transmitted. talkak works locally on this Mac.")
            }
        }
        .padding()
        .frame(width: 420)
    }
}
