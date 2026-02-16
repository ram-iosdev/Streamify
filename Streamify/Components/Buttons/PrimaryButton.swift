import SwiftUI

struct PrimaryButton: View {

    let title: String
    let systemImage: String?
    let action: () -> Void

    init(
        title: String,
        systemImage: String? = nil,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.systemImage = systemImage
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: StreamifySpacing.sm) {
                if let systemImage {
                    Image(systemName: systemImage)
                }
                Text(title)
            }
            .font(StreamifyFont.section)
            .foregroundColor(.black)
            .frame(maxWidth: .infinity, minHeight: 48)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 6))
        }
    }
}

#Preview {
    PrimaryButton(
        title: "Play",
        systemImage: "play.fill"
    ) {
        print("Primary button tapped")
    }
    .padding()
    .background(Color.gray.opacity(0.2))
}
