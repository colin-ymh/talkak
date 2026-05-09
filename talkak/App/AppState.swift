import Combine
import Foundation

@MainActor
final class AppState: ObservableObject {
    @Published var isEnabled: Bool
    @Published var volume: Double
    @Published var selectedProfileId: String
    @Published var isAccessibilityPermissionGranted: Bool

    private let settingsStore: SettingsStore
    private let permissionManager: AccessibilityPermissionManager

    init(
        settingsStore: SettingsStore = SettingsStore(),
        permissionManager: AccessibilityPermissionManager = AccessibilityPermissionManager()
    ) {
        self.settingsStore = settingsStore
        self.permissionManager = permissionManager
        self.isEnabled = settingsStore.isEnabled
        self.volume = settingsStore.volume
        self.selectedProfileId = settingsStore.selectedProfileId
        self.isAccessibilityPermissionGranted = permissionManager.isPermissionGranted
    }

    func refreshPermissionStatus() {
        isAccessibilityPermissionGranted = permissionManager.isPermissionGranted
    }
}
