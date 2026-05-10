import Foundation

struct AppSettings: Equatable {
    static let defaultIsEnabled = true
    static let defaultVolume = 0.6
    static let defaultSelectedProfileId = "default"
    static let defaultLanguageCode = AppLanguage.english.rawValue
    static let defaultSoundProfileIdOverride = ""

    var isEnabled: Bool
    var volume: Double
    var selectedProfileId: String
    var languageCode: String
    var enterSoundProfileIdOverride: String

    static let `default` = AppSettings(
        isEnabled: defaultIsEnabled,
        volume: defaultVolume,
        selectedProfileId: defaultSelectedProfileId,
        languageCode: defaultLanguageCode,
        enterSoundProfileIdOverride: defaultSoundProfileIdOverride
    )
}
