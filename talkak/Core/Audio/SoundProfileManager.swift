import Foundation

struct SoundProfileManager {
    static let `default` = SoundProfileManager()

    let profiles: [SoundProfile] = [
        SoundProfile(id: "default", name: "Default")
    ]

    var defaultProfile: SoundProfile {
        profiles[0]
    }

    func profile(for id: String) -> SoundProfile {
        profiles.first { $0.id == id } ?? defaultProfile
    }
}
