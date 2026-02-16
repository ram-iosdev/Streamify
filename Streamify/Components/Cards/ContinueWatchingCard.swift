import SwiftUI

struct ContinueWatchingCard: View {

    let title: Title
    let progress: Double   // 0.0 → 1.0

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            PosterCard(title: title)

            ProgressView(value: progress)
                .tint(StreamifyColors.primaryRed)
        }
        .frame(width: 120)
    }
}

#Preview {
    ContinueWatchingCard(
        title: MockTitles.single,
        progress: 0.4
    )
    .padding()
    .background(StreamifyColors.background)
}
