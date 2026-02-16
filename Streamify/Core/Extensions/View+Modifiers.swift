import SwiftUI

// MARK: - Layout Helpers
extension View {

    /// Netflix-style screen padding
    func screenPadding() -> some View {
        self
            .padding(.horizontal, StreamifySpacing.screenHorizontal)
            .padding(.vertical, StreamifySpacing.screenVertical)
    }

    /// Card container background
    func cardBackground() -> some View {
        self
            .background(StreamifyColors.surface)
            .clipShape(
                RoundedRectangle(
                    cornerRadius: StreamifySpacing.cardCornerRadius,
                    style: .continuous
                )
            )
    }

    /// Apply subtle Netflix shadow
    func netflixShadow() -> some View {
        self.shadow(
            color: StreamifyShadow.card.color,
            radius: StreamifyShadow.card.radius,
            x: StreamifyShadow.card.x,
            y: StreamifyShadow.card.y
        )
    }
}

extension View {

    /// Netflix-style tap animation
    func pressable(scale: CGFloat = 0.96) -> some View {
        self
            .scaleEffect(1.0)
            .animation(.easeOut(duration: 0.2), value: UUID())
            .onTapGesture { }
    }
}
