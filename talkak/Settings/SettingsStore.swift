import Foundation

struct SettingsStore {
    private enum Key {
        static let isEnabled = "isEnabled"
        static let volume = "volume"
        static let selectedProfileId = "selectedProfileId"
    }

    private let userDefaults: UserDefaults

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }

    var isEnabled: Bool {
        get {
            if userDefaults.object(forKey: Key.isEnabled) == nil {
                return true
            }

            return userDefaults.bool(forKey: Key.isEnabled)
        }
        nonmutating set {
            userDefaults.set(newValue, forKey: Key.isEnabled)
        }
    }

    var volume: Double {
        get {
            if userDefaults.object(forKey: Key.volume) == nil {
                return 0.5
            }

            return userDefaults.double(forKey: Key.volume)
        }
        nonmutating set {
            userDefaults.set(newValue, forKey: Key.volume)
        }
    }

    var selectedProfileId: String {
        get {
            userDefaults.string(forKey: Key.selectedProfileId) ?? SoundProfileManager.default.defaultProfile.id
        }
        nonmutating set {
            userDefaults.set(newValue, forKey: Key.selectedProfileId)
        }
    }
}
