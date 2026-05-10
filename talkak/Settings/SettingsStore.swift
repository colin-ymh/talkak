import Foundation

struct SettingsStore {
    enum Key {
        static let isEnabled = "isEnabled"
        static let volume = "volume"
        static let selectedProfileId = "selectedProfileId"
        static let languageCode = "languageCode"
        static let enterSoundProfileIdOverride = "enterSoundProfileIdOverride"
    }

    private let userDefaults: UserDefaults

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }

    func load() -> AppSettings {
        AppSettings(
            isEnabled: loadIsEnabled(),
            volume: loadVolume(),
            selectedProfileId: loadSelectedProfileId(),
            languageCode: loadLanguageCode(),
            enterSoundProfileIdOverride: loadSoundProfileIdOverride(forKey: Key.enterSoundProfileIdOverride)
        )
    }

    func save(_ settings: AppSettings) {
        userDefaults.set(settings.isEnabled, forKey: Key.isEnabled)
        userDefaults.set(clampedVolume(settings.volume), forKey: Key.volume)
        userDefaults.set(settings.selectedProfileId, forKey: Key.selectedProfileId)
        userDefaults.set(AppLanguage.resolved(settings.languageCode).rawValue, forKey: Key.languageCode)
        saveSoundProfileIdOverride(settings.enterSoundProfileIdOverride, forKey: Key.enterSoundProfileIdOverride)
    }

    var isEnabled: Bool {
        get {
            loadIsEnabled()
        }
        nonmutating set {
            userDefaults.set(newValue, forKey: Key.isEnabled)
        }
    }

    var volume: Double {
        get {
            loadVolume()
        }
        nonmutating set {
            userDefaults.set(clampedVolume(newValue), forKey: Key.volume)
        }
    }

    var selectedProfileId: String {
        get {
            loadSelectedProfileId()
        }
        nonmutating set {
            userDefaults.set(newValue, forKey: Key.selectedProfileId)
        }
    }

    var languageCode: String {
        get {
            loadLanguageCode()
        }
        nonmutating set {
            userDefaults.set(AppLanguage.resolved(newValue).rawValue, forKey: Key.languageCode)
        }
    }

    private func loadIsEnabled() -> Bool {
        guard userDefaults.object(forKey: Key.isEnabled) != nil else {
            return AppSettings.defaultIsEnabled
        }

        return userDefaults.bool(forKey: Key.isEnabled)
    }

    private func loadVolume() -> Double {
        guard userDefaults.object(forKey: Key.volume) != nil else {
            return AppSettings.defaultVolume
        }

        return clampedVolume(userDefaults.double(forKey: Key.volume))
    }

    private func loadSelectedProfileId() -> String {
        let profileId = userDefaults.string(forKey: Key.selectedProfileId) ?? AppSettings.defaultSelectedProfileId
        return profileId.isEmpty ? AppSettings.defaultSelectedProfileId : profileId
    }

    private func loadLanguageCode() -> String {
        AppLanguage.resolved(userDefaults.string(forKey: Key.languageCode) ?? AppSettings.defaultLanguageCode).rawValue
    }

    private func loadSoundProfileIdOverride(forKey key: String) -> String {
        sanitizeSoundProfileIdOverride(userDefaults.string(forKey: key) ?? AppSettings.defaultSoundProfileIdOverride)
    }

    private func saveSoundProfileIdOverride(_ profileId: String, forKey key: String) {
        let sanitizedProfileId = sanitizeSoundProfileIdOverride(profileId)
        if sanitizedProfileId.isEmpty {
            userDefaults.removeObject(forKey: key)
        } else {
            userDefaults.set(sanitizedProfileId, forKey: key)
        }
    }

    private func sanitizeSoundProfileIdOverride(_ profileId: String) -> String {
        let allowedProfileIds = Set(SoundProfileManager.default.profiles.map(\.id) + [""])
        return allowedProfileIds.contains(profileId) ? profileId : AppSettings.defaultSoundProfileIdOverride
    }

    private func clampedVolume(_ volume: Double) -> Double {
        min(max(volume, 0.0), 1.0)
    }
}
