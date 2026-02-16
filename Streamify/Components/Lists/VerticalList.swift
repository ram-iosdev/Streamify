import SwiftUI

struct VerticalList: View {

    let titles: [Title]

    var body: some View {
        List(titles) { title in
            NavigationLink(value: title) {
                HStack(spacing: StreamifySpacing.md) {
                    PosterCard(title: title)

                    Text(title.displayTitle)
                        .bodyStyle()
                }
            }
            .buttonStyle(.plain)
        }
        .listStyle(.plain)
    }
}

#Preview {
    NavigationStack {
        VerticalList(titles: MockTitles.trending)
            .background(StreamifyColors.background)
    }
}
