import AVFoundation
import Foundation

final class SoundPlayer {
    private let profileManager: SoundProfileManager
    private let bundle: Bundle
    private let poolSize: Int

    private struct SoundKey: Hashable {
        let profileId: String
        let soundName: String
    }

    private var playerPools: [SoundKey: [AVAudioPlayer]] = [:]
    private var nextPlayerIndexBySoundKey: [SoundKey: Int] = [:]
    private var soundProfileOverrides: [KeyType: SoundProfile] = [:]

    var volume: Double = 1.0 {
        didSet {
            volume = clampedVolume(volume)
            applyVolume()
        }
    }

    private(set) var selectedProfile: SoundProfile

    init(
        profileManager: SoundProfileManager = .default,
        bundle: Bundle = .main,
        poolSize: Int = 4
    ) {
        self.profileManager = profileManager
        self.bundle = bundle
        self.poolSize = max(poolSize, 1)
        self.selectedProfile = profileManager.defaultProfile
        prepare(profile: selectedProfile)
    }

    func prepare(profile: SoundProfile, volume: Double? = nil, soundProfileOverrides: [KeyType: SoundProfile] = [:]) {
        selectedProfile = profile
        self.soundProfileOverrides = soundProfileOverrides
        if let volume {
            self.volume = volume
        }

        preloadSounds(for: profile, soundProfileOverrides: soundProfileOverrides)
    }

    func play(for keyType: KeyType) {
        guard let soundKey = playableSoundKey(for: keyType),
              let players = playerPools[soundKey],
              !players.isEmpty else {
            return
        }

        let nextIndex = nextPlayerIndexBySoundKey[soundKey, default: 0] % players.count
        let player = players[nextIndex]
        player.currentTime = 0
        player.volume = Float(volume)
        player.play()

        nextPlayerIndexBySoundKey[soundKey] = (nextIndex + 1) % players.count
    }

    func playTestSound() {
        play(for: .normal)
    }

    private func playableSoundKey(for keyType: KeyType) -> SoundKey? {
        guard keyType != .ignored else {
            return nil
        }

        if let overrideProfile = soundProfileOverrides[keyType] {
            let overrideSoundKey = SoundKey(profileId: overrideProfile.id, soundName: overrideProfile.normalSoundName)
            if playerPools[overrideSoundKey] != nil {
                return overrideSoundKey
            }
        }

        if let soundName = selectedProfile.soundName(for: keyType) {
            let soundKey = SoundKey(profileId: selectedProfile.id, soundName: soundName)
            if playerPools[soundKey] != nil {
                return soundKey
            }
        }

        let fallbackSoundKey = SoundKey(profileId: selectedProfile.id, soundName: selectedProfile.normalSoundName)
        return playerPools[fallbackSoundKey] == nil ? nil : fallbackSoundKey
    }

    private func preloadSounds(for profile: SoundProfile, soundProfileOverrides: [KeyType: SoundProfile]) {
        playerPools.removeAll()
        nextPlayerIndexBySoundKey.removeAll()

        let keyTypes: [KeyType] = [.normal, .space, .enter, .backspace, .escape]

        for keyType in keyTypes {
            guard let soundName = profile.soundName(for: keyType),
                  let url = profileManager.soundURL(for: keyType, profile: profile, in: bundle) else {
                continue
            }

            let soundKey = SoundKey(profileId: profile.id, soundName: soundName)
            guard playerPools[soundKey] == nil else {
                continue
            }

            let players = makePlayerPool(url: url)
            if !players.isEmpty {
                playerPools[soundKey] = players
                nextPlayerIndexBySoundKey[soundKey] = 0
            }
        }

        for profile in soundProfileOverrides.values {
            let soundKey = SoundKey(profileId: profile.id, soundName: profile.normalSoundName)
            guard playerPools[soundKey] == nil,
                  let url = profileManager.soundURL(for: .normal, profile: profile, in: bundle) else {
                continue
            }

            let players = makePlayerPool(url: url)
            if !players.isEmpty {
                playerPools[soundKey] = players
                nextPlayerIndexBySoundKey[soundKey] = 0
            }
        }
    }

    private func makePlayerPool(url: URL) -> [AVAudioPlayer] {
        (0..<poolSize).compactMap { _ in
            guard let player = try? AVAudioPlayer(contentsOf: url) else {
                return nil
            }

            player.volume = Float(volume)
            player.prepareToPlay()
            return player
        }
    }

    private func applyVolume() {
        for players in playerPools.values {
            for player in players {
                player.volume = Float(volume)
            }
        }
    }

    private func clampedVolume(_ volume: Double) -> Double {
        min(max(volume, 0.0), 1.0)
    }
}
