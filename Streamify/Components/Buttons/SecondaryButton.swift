import SwiftUI

struct SecondaryButton: View {

    let title: String
    let systemImage: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: StreamifySpacing.sm) {
                Image(systemName: systemImage)
                Text(title)
            }
            .font(StreamifyFont.bodyMedium)
            .foregroundColor(StreamifyColors.textPrimary)
            .frame(maxWidth: .infinity, minHeight: 48)
            .background(StreamifyColors.surface)
            .clipShape(RoundedRectangle(cornerRadius: 6))
        }
    }
}

#Preview {
    SecondaryButton(
        title: "My List",
        systemImage: "plus",
        action: {}
    )
    .padding()
    .background(StreamifyColors.background)
}
