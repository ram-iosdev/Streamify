import SwiftUI

extension Text {

    // MARK: - Titles
    func heroTitleStyle() -> some View {
        self
            .font(StreamifyFont.heroTitle)
            .foregroundStyle(StreamifyColors.textPrimary)
    }

    func sectionTitleStyle() -> some View {
        self
            .font(StreamifyFont.section)
            .foregroundStyle(StreamifyColors.textPrimary)
    }

    // MARK: - Body
    func bodyStyle() -> some View {
        self
            .font(StreamifyFont.body)
            .foregroundStyle(StreamifyColors.textSecondary)
    }

    // MARK: - Caption
    func captionStyle() -> some View {
        self
            .font(StreamifyFont.caption)
            .foregroundStyle(StreamifyColors.textMuted)
    }
}
