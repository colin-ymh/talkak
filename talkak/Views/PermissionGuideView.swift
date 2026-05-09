import SwiftUI

struct PermissionGuideView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Accessibility Permission Required")
                .font(.headline)

            Text("Accessibility permission is required to detect key press events. Typed content is not stored or transmitted. talkak works locally on this Mac.")
                .font(.body)
        }
        .padding()
    }
}
