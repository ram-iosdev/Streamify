import SwiftUI

struct HorizontalRow: View {

    let title: String
    let items: [Title]
    let onSelect: ((Title) -> Void)?

    init(
        title: String,
        items: [Title],
        onSelect: ((Title) -> Void)? = nil
    ) {
        self.title = title
        self.items = items
        self.onSelect = onSelect
    }

    var body: some View {
        VStack(alignment: .leading, spacing: StreamifySpacing.sm) {

            Text(title)
                .sectionTitleStyle()
                .padding(.horizontal, StreamifySpacing.screenHorizontal)

            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(spacing: StreamifySpacing.sm) {
                    ForEach(items) { item in

                        // ✅ Navigation-aware tap handling
                        if let onSelect {
                            PosterCard(title: item)
                                .onTapGesture {
                                    onSelect(item)
                                }
                        } else {
                            NavigationLink(value: item) {
                                PosterCard(title: item)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(.horizontal, StreamifySpacing.screenHorizontal)
            }
        }
    }
}

#Preview {
    NavigationStack {
        HorizontalRow(
            title: "Trending Now",
            items: MockTitles.trending
        )
        .background(StreamifyColors.background)
    }
}
