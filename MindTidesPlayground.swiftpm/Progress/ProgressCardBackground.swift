import SwiftUI

struct ProgressCardBackground: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 30)
            .fill(LinearGradient(
                colors: [.orange.opacity(0.15), .blue.opacity(0.3)],
                startPoint: .top,
                endPoint: .bottom
            ))
    }
}
