import ApplicationServices
import Foundation

final class KeyboardEventManager {
    var onKeyDown: ((KeyType) -> Void)?

    private let classifier: KeyClassifier
    private let permissionManager: AccessibilityPermissionManager
    private var eventTap: CFMachPort?
    private var runLoopSource: CFRunLoopSource?
    private var isRunning = false

    init(
        classifier: KeyClassifier = KeyClassifier(),
        permissionManager: AccessibilityPermissionManager = AccessibilityPermissionManager()
    ) {
        self.classifier = classifier
        self.permissionManager = permissionManager
    }

    func start() {
        guard !isRunning else {
            return
        }

        guard permissionManager.isPermissionGranted else {
            stop()
            return
        }

        let eventMask = CGEventMask(1 << CGEventType.keyDown.rawValue)
        let userInfo = Unmanaged.passUnretained(self).toOpaque()

        guard let eventTap = CGEvent.tapCreate(
            tap: .cgSessionEventTap,
            place: .headInsertEventTap,
            options: .listenOnly,
            eventsOfInterest: eventMask,
            callback: Self.eventTapCallback,
            userInfo: userInfo
        ) else {
            stop()
            return
        }

        guard let runLoopSource = CFMachPortCreateRunLoopSource(kCFAllocatorDefault, eventTap, 0) else {
            CFMachPortInvalidate(eventTap)
            stop()
            return
        }

        self.eventTap = eventTap
        self.runLoopSource = runLoopSource

        CFRunLoopAddSource(CFRunLoopGetMain(), runLoopSource, .commonModes)
        CGEvent.tapEnable(tap: eventTap, enable: true)
        isRunning = true
    }

    func stop() {
        if let eventTap {
            CGEvent.tapEnable(tap: eventTap, enable: false)
        }

        if let runLoopSource {
            CFRunLoopRemoveSource(CFRunLoopGetMain(), runLoopSource, .commonModes)
        }

        if let eventTap {
            CFMachPortInvalidate(eventTap)
        }

        runLoopSource = nil
        eventTap = nil
        isRunning = false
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

    private func handleEventTapDisabled() {
        guard let eventTap, isRunning else {
            return
        }

        CGEvent.tapEnable(tap: eventTap, enable: true)
    }

    private static let eventTapCallback: CGEventTapCallBack = { _, type, event, userInfo in
        guard let userInfo else {
            return Unmanaged.passUnretained(event)
        }

        let manager = Unmanaged<KeyboardEventManager>.fromOpaque(userInfo).takeUnretainedValue()

        if type == .tapDisabledByTimeout || type == .tapDisabledByUserInput {
            Task { @MainActor in
                manager.handleEventTapDisabled()
            }

            return Unmanaged.passUnretained(event)
        }

        guard type == .keyDown else {
            return Unmanaged.passUnretained(event)
        }

        let keyCode = UInt16(event.getIntegerValueField(.keyboardEventKeycode))

        Task { @MainActor in
            manager.handleKeyCode(keyCode)
        }

        return Unmanaged.passUnretained(event)
    }
}
