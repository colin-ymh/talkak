import Combine
import Foundation

@MainActor
final class SettingsViewModel: ObservableObject {
    @Published var isEnabled: Bool {
        didSet {
            settingsStore.isEnabled = isEnabled
        }
    }

    @Published var volume: Double {
        didSet {
            settingsStore.volume = volume
        }
    }

    @Published var selectedProfileId: String {
        didSet {
            settingsStore.selectedProfileId = selectedProfileId
        }
    }

    private let settingsStore: SettingsStore

    init(settingsStore: SettingsStore = SettingsStore()) {
        self.settingsStore = settingsStore
        self.isEnabled = settingsStore.isEnabled
        self.volume = settingsStore.volume
        self.selectedProfileId = settingsStore.selectedProfileId
    }
}
