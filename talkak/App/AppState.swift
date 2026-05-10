import Combine
import AppKit
import Foundation

@MainActor
final class AppState: ObservableObject {
    @Published var isEnabled: Bool {
        didSet {
            saveSettings()
            syncKeyboardMonitoring()
        }
    }

    @Published var volume: Double {
        didSet {
            if volume != clampedVolume(volume) {
                volume = clampedVolume(volume)
                return
            }

            saveSettings()
            soundPlayer.volume = volume
        }
    }

    @Published var selectedProfileId: String {
        didSet {
            let resolvedProfileId = soundProfileManager.resolvedProfileId(for: selectedProfileId)
            if selectedProfileId != resolvedProfileId {
                selectedProfileId = resolvedProfileId
                return
            }

            saveSettings()
            prepareSoundPlayer()
        }
    }

    @Published var language: AppLanguage {
        didSet {
            saveSettings()
        }
    }

    @Published var enterSoundProfileIdOverride: String {
        didSet {
            let sanitizedProfileId = sanitizedSoundProfileIdOverride(enterSoundProfileIdOverride)
            if enterSoundProfileIdOverride != sanitizedProfileId {
                enterSoundProfileIdOverride = sanitizedProfileId
                return
            }

            saveSettings()
            prepareSoundPlayer()
        }
    }

    @Published var isAccessibilityPermissionGranted: Bool

    private let settingsStore: SettingsStore
    private let permissionManager: AccessibilityPermissionManager
    private let soundProfileManager: SoundProfileManager
    private let soundPlayer: SoundPlayer
    private let keyboardEventManager: KeyboardEventManager
    private var cancellables: Set<AnyCancellable> = []

    init(
        settingsStore: SettingsStore? = nil,
        permissionManager: AccessibilityPermissionManager? = nil,
        soundProfileManager: SoundProfileManager? = nil,
        soundPlayer: SoundPlayer? = nil,
        keyboardEventManager: KeyboardEventManager? = nil
    ) {
        let settingsStore = settingsStore ?? SettingsStore()
        let permissionManager = permissionManager ?? AccessibilityPermissionManager()
        let soundProfileManager = soundProfileManager ?? .default
        let settings = settingsStore.load()
        let selectedProfileId = soundProfileManager.resolvedProfileId(for: settings.selectedProfileId)
        let soundPlayer = soundPlayer ?? SoundPlayer(profileManager: soundProfileManager)
        let keyboardEventManager = keyboardEventManager ?? KeyboardEventManager(permissionManager: permissionManager)

        self.settingsStore = settingsStore
        self.permissionManager = permissionManager
        self.soundProfileManager = soundProfileManager
        self.soundPlayer = soundPlayer
        self.keyboardEventManager = keyboardEventManager
        self.isEnabled = settings.isEnabled
        self.volume = settings.volume
        self.selectedProfileId = selectedProfileId
        self.language = AppLanguage.resolved(settings.languageCode)
        self.enterSoundProfileIdOverride = settings.enterSoundProfileIdOverride
        self.isAccessibilityPermissionGranted = permissionManager.isPermissionGranted
        prepareSoundPlayer()
        self.keyboardEventManager.onKeyDown = { [weak self] keyType in
            self?.handleKeyDown(keyType)
        }
        NotificationCenter.default.publisher(for: NSApplication.willTerminateNotification)
            .sink { [weak self] _ in
                Task { @MainActor in
                    self?.stopKeyboardMonitoring()
                }
            }
            .store(in: &cancellables)
        syncKeyboardMonitoring()
    }

    var soundProfiles: [SoundProfile] {
        soundProfileManager.profiles
    }

    var enterSoundProfiles: [SoundProfile] {
        soundProfileManager.profiles
    }

    var selectedSoundProfileName: String {
        soundProfileManager.profile(for: selectedProfileId).name
    }

    var selectedSoundProfile: SoundProfile {
        soundProfileManager.profile(for: selectedProfileId)
    }

    var strings: AppStrings {
        AppStrings(language: language)
    }

    var settings: AppSettings {
        AppSettings(
            isEnabled: isEnabled,
            volume: volume,
            selectedProfileId: selectedProfileId,
            languageCode: language.rawValue,
            enterSoundProfileIdOverride: enterSoundProfileIdOverride
        )
    }

    func update(isEnabled: Bool) {
        self.isEnabled = isEnabled
    }

    func update(volume: Double) {
        self.volume = min(max(volume, 0.0), 1.0)
    }

    func update(selectedProfileId: String) {
        self.selectedProfileId = soundProfileManager.resolvedProfileId(for: selectedProfileId)
    }

    func update(language: AppLanguage) {
        self.language = language
    }

    func updateEnterSoundProfileIdOverride(_ profileId: String) {
        enterSoundProfileIdOverride = sanitizedSoundProfileIdOverride(profileId)
    }

    func refreshPermissionStatus() {
        isAccessibilityPermissionGranted = permissionManager.isPermissionGranted
        syncKeyboardMonitoring()
    }

    func openAccessibilitySettings() {
        permissionManager.openAccessibilitySettings()
    }

    func playTestSound() {
        guard isEnabled else {
            return
        }

        prepareSoundPlayer()
        soundPlayer.playTestSound()
    }

    func stopKeyboardMonitoring() {
        keyboardEventManager.stop()
    }

    private func handleKeyDown(_ keyType: KeyType) {
        guard isEnabled, isAccessibilityPermissionGranted else {
            return
        }

        soundPlayer.volume = volume
        soundPlayer.play(for: keyType)
    }

    private func syncKeyboardMonitoring() {
        guard isAccessibilityPermissionGranted, isEnabled else {
            keyboardEventManager.stop()
            return
        }

        keyboardEventManager.start()
    }

    private func saveSettings() {
        settingsStore.save(settings)
    }

    private func prepareSoundPlayer() {
        soundPlayer.prepare(
            profile: selectedSoundProfile,
            volume: volume,
            soundProfileOverrides: soundProfileOverrides
        )
    }

    private var soundProfileOverrides: [KeyType: SoundProfile] {
        var overrides: [KeyType: SoundProfile] = [:]

        if !enterSoundProfileIdOverride.isEmpty {
            overrides[.enter] = soundProfileManager.profile(for: enterSoundProfileIdOverride)
        }

        return overrides
    }

    private func sanitizedSoundProfileIdOverride(_ profileId: String) -> String {
        let allowedProfileIds = Set(soundProfiles.map(\.id) + [""])
        return allowedProfileIds.contains(profileId) ? profileId : AppSettings.defaultSoundProfileIdOverride
    }

    private func clampedVolume(_ volume: Double) -> Double {
        min(max(volume, 0.0), 1.0)
    }
}
