import Foundation

struct KeyClassifier {
    func classify(keyCode: UInt16) -> KeyType {
        switch keyCode {
        case 36, 76:
            return .enter
        case 49:
            return .space
        case 51, 117:
            return .backspace
        case 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63:
            return .ignored
        default:
            return .normal
        }
    }
}
