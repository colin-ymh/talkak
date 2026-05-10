import Combine
import Foundation

@MainActor
final class SettingsViewModel: ObservableObject {
    @Published var isEnabled: Bool {
        didSet {
            saveSettings()
        }
    }

    @Published var volume: Double {
        didSet {
            if volume != clampedVolume(volume) {
                volume = clampedVolume(volume)
                return
            }

            saveSettings()
        }
    }

    @Published var selectedProfileId: String {
        didSet {
            if selectedProfileId.isEmpty {
                selectedProfileId = AppSettings.defaultSelectedProfileId
                return
            }

            saveSettings()
        }
    }

    @Published var language: AppLanguage {
        didSet {
            saveSettings()
        }
    }

    @Published var enterSoundProfileIdOverride: String {
        didSet {
            saveSettings()
        }
    }

    private let settingsStore: SettingsStore

    init(settingsStore: SettingsStore? = nil) {
        let settingsStore = settingsStore ?? SettingsStore()
        let settings = settingsStore.load()

        self.settingsStore = settingsStore
        self.isEnabled = settings.isEnabled
        self.volume = settings.volume
        self.selectedProfileId = settings.selectedProfileId
        self.language = AppLanguage.resolved(settings.languageCode)
        self.enterSoundProfileIdOverride = settings.enterSoundProfileIdOverride
    }

    var settings: AppSettings {
        AppSettings(
            isEnabled: isEnabled,
            volume: volume,
            selectedProfileId: selectedProfileId,
            languageCode: language.rawValue,
            enterSoundProfileIdOverride: enterSoundProfileIdOverride
        )
    }

    func resetToDefaults() {
        apply(AppSettings.default)
    }

    func apply(_ settings: AppSettings) {
        isEnabled = settings.isEnabled
        volume = clampedVolume(settings.volume)
        selectedProfileId = settings.selectedProfileId.isEmpty ? AppSettings.defaultSelectedProfileId : settings.selectedProfileId
        language = AppLanguage.resolved(settings.languageCode)
        enterSoundProfileIdOverride = settings.enterSoundProfileIdOverride
        saveSettings()
    }

    private func saveSettings() {
        settingsStore.save(settings)
    }

    private func clampedVolume(_ volume: Double) -> Double {
        min(max(volume, 0.0), 1.0)
    }
}
