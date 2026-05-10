import Foundation

struct KeyClassifier {
    private enum KeyCode {
        static let returnKey: UInt16 = 36
        static let tab: UInt16 = 48
        static let space: UInt16 = 49
        static let delete: UInt16 = 51
        static let escape: UInt16 = 53
        static let command: UInt16 = 55
        static let shift: UInt16 = 56
        static let capsLock: UInt16 = 57
        static let option: UInt16 = 58
        static let control: UInt16 = 59
        static let rightShift: UInt16 = 60
        static let rightOption: UInt16 = 61
        static let rightControl: UInt16 = 62
        static let function: UInt16 = 63
        static let keypadEnter: UInt16 = 76
        static let forwardDelete: UInt16 = 117
        static let leftArrow: UInt16 = 123
        static let rightArrow: UInt16 = 124
        static let downArrow: UInt16 = 125
        static let upArrow: UInt16 = 126
    }

    func classify(keyCode: UInt16) -> KeyType {
        Self.classify(keyCode: keyCode)
    }

    static func classify(keyCode: UInt16) -> KeyType {
        switch keyCode {
        case KeyCode.returnKey, KeyCode.keypadEnter:
            return .enter
        case KeyCode.space:
            return .space
        case KeyCode.delete, KeyCode.forwardDelete:
            return .backspace
        case KeyCode.escape:
            return .escape
        case _ where ignoredKeyCodes.contains(keyCode):
            return .ignored
        default:
            return .normal
        }
    }

    static func isIgnored(keyCode: UInt16) -> Bool {
        classify(keyCode: keyCode) == .ignored
    }

    private static let ignoredKeyCodes: Set<UInt16> = [
        KeyCode.tab,
        KeyCode.command,
        KeyCode.shift,
        KeyCode.capsLock,
        KeyCode.option,
        KeyCode.control,
        KeyCode.rightShift,
        KeyCode.rightOption,
        KeyCode.rightControl,
        KeyCode.function,
        KeyCode.leftArrow,
        KeyCode.rightArrow,
        KeyCode.downArrow,
        KeyCode.upArrow
    ]
}
