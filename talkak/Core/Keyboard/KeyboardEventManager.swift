import Foundation

final class KeyboardEventManager {
    var onKeyDown: ((KeyType) -> Void)?

    private let classifier: KeyClassifier
    private let permissionManager: AccessibilityPermissionManager

    init(
        classifier: KeyClassifier = KeyClassifier(),
        permissionManager: AccessibilityPermissionManager = AccessibilityPermissionManager()
    ) {
        self.classifier = classifier
        self.permissionManager = permissionManager
    }

    func start() {
    }

    func stop() {
    }

    func handleKeyCode(_ keyCode: UInt16) {
        guard permissionManager.isPermissionGranted else {
            return
        }

        let keyType = classifier.classify(keyCode: keyCode)
        guard keyType != .ignored else {
            return
        }

        onKeyDown?(keyType)
    }
}
