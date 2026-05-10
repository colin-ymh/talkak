import Foundation

enum AppLanguage: String, CaseIterable, Identifiable {
    case english = "en"
    case korean = "ko"
    case japanese = "ja"
    case chinese = "zh-Hans"

    var id: String {
        rawValue
    }

    var displayName: String {
        switch self {
        case .english:
            return "English"
        case .korean:
            return "한국어"
        case .japanese:
            return "日本語"
        case .chinese:
            return "中文"
        }
    }

    static func resolved(_ code: String) -> AppLanguage {
        AppLanguage(rawValue: code) ?? .english
    }
}
