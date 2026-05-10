import SwiftUI

struct PermissionGuideView: View {
    let strings: AppStrings
    var openSettings: (() -> Void)?

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(strings.permissionTitle)
                .font(.headline)

            Text(strings.permissionRequired)
            Text(strings.typedContentNotStored)
            Text(strings.typedContentNotTransmitted)
            Text(strings.worksLocally)

            if let openSettings {
                Button(strings.openAccessibilitySettings) {
                    openSettings()
                }
                .padding(.top, 4)
            }
        }
        .font(.footnote)
        .foregroundStyle(.secondary)
        .padding(.vertical, 4)
    }
}
