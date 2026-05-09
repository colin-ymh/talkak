import Foundation

final class SoundPlayer {
    var volume: Double = 1.0
    var selectedProfile: SoundProfile = SoundProfileManager.default.defaultProfile

    func prepare(profile: SoundProfile) {
        selectedProfile = profile
    }

    func play(for keyType: KeyType) {
    }
}
