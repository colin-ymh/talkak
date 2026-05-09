import ApplicationServices
import Foundation

struct AccessibilityPermissionManager {
    var isPermissionGranted: Bool {
        AXIsProcessTrusted()
    }
}
