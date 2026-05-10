import Foundation

struct SoundProfile: Identifiable, Hashable {
    let id: String
    let name: String
    let resourceFolderName: String
    let normalSoundName: String
    let spaceSoundName: String
    let enterSoundName: String
    let backspaceSoundName: String
    let escapeSoundName: String

    init(
        id: String,
        name: String,
        resourceFolderName: String? = nil,
        normalSoundName: String,
        spaceSoundName: String,
        enterSoundName: String,
        backspaceSoundName: String,
        escapeSoundName: String
    ) {
        self.id = id
        self.name = name
        self.resourceFolderName = resourceFolderName ?? id
        self.normalSoundName = normalSoundName
        self.spaceSoundName = spaceSoundName
        self.enterSoundName = enterSoundName
        self.backspaceSoundName = backspaceSoundName
        self.escapeSoundName = escapeSoundName
    }

    func soundName(for keyType: KeyType) -> String? {
        switch keyType {
        case .normal:
            return normalSoundName
        case .space:
            return spaceSoundName
        case .enter:
            return enterSoundName
        case .backspace:
            return backspaceSoundName
        case .escape:
            return escapeSoundName
        case .ignored:
            return nil
        }
    }
}
