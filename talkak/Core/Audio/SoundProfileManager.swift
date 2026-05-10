import Foundation

struct SoundProfileManager {
    static let `default` = SoundProfileManager()

    let profiles: [SoundProfile] = [
        SoundProfile(
            id: "default",
            name: "Default",
            normalSoundName: "normal",
            spaceSoundName: "space",
            enterSoundName: "enter",
            backspaceSoundName: "backspace",
            escapeSoundName: "escape"
        ),
        SoundProfile(id: "keyboard1", name: "Keyboard 1", normalSoundName: "normal", spaceSoundName: "space", enterSoundName: "enter", backspaceSoundName: "backspace", escapeSoundName: "escape"),
        SoundProfile(id: "keyboard2", name: "Keyboard 2", normalSoundName: "normal", spaceSoundName: "space", enterSoundName: "enter", backspaceSoundName: "backspace", escapeSoundName: "escape"),
        SoundProfile(id: "keyboard3", name: "Keyboard 3", normalSoundName: "normal", spaceSoundName: "space", enterSoundName: "enter", backspaceSoundName: "backspace", escapeSoundName: "escape"),
        SoundProfile(id: "keyboard4", name: "Keyboard 4", normalSoundName: "normal", spaceSoundName: "space", enterSoundName: "enter", backspaceSoundName: "backspace", escapeSoundName: "escape"),
        SoundProfile(id: "bomb", name: "Bomb", normalSoundName: "normal", spaceSoundName: "space", enterSoundName: "enter", backspaceSoundName: "backspace", escapeSoundName: "escape"),
        SoundProfile(id: "fart", name: "Fart", normalSoundName: "normal", spaceSoundName: "space", enterSoundName: "enter", backspaceSoundName: "backspace", escapeSoundName: "escape"),
        SoundProfile(id: "pop", name: "Pop", normalSoundName: "normal", spaceSoundName: "space", enterSoundName: "enter", backspaceSoundName: "backspace", escapeSoundName: "escape")
    ]

    var defaultProfile: SoundProfile {
        profiles[0]
    }

    func profile(for id: String) -> SoundProfile {
        profiles.first { $0.id == id } ?? defaultProfile
    }

    func resolvedProfileId(for id: String) -> String {
        profiles.contains { $0.id == id } ? id : defaultProfile.id
    }

    func soundURL(for keyType: KeyType, profile: SoundProfile, in bundle: Bundle = .main) -> URL? {
        guard let soundName = profile.soundName(for: keyType) else {
            return nil
        }

        return soundURL(named: soundName, profile: profile, in: bundle)
    }

    private func soundURL(named soundName: String, profile: SoundProfile, in bundle: Bundle) -> URL? {
        let extensions = ["wav", "aiff", "caf", "mp3", "m4a"]
        let subdirectories = [
            "Sounds/\(profile.resourceFolderName)",
            "Resources/Sounds/\(profile.resourceFolderName)"
        ]

        for subdirectory in subdirectories {
            for fileExtension in extensions {
                if let url = bundle.url(forResource: soundName, withExtension: fileExtension, subdirectory: subdirectory) {
                    return url
                }
            }
        }

        for fileExtension in extensions {
            if let url = bundle.url(forResource: soundName, withExtension: fileExtension) {
                return url
            }
        }

        return nil
    }
}
