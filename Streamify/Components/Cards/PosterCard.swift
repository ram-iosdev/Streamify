import SwiftUI

struct PosterCard: View {

    let title: Title

    var body: some View {
        AsyncImage(url: URL(string: title.posterURL ?? "")) { image in
            image
                .resizable()
                .scaledToFill()
        } placeholder: {
            Color.gray.opacity(0.3)
        }
        .frame(width: 120, height: 180)
        .clipShape(RoundedRectangle(cornerRadius: 4))
    }
}

#Preview {
    PosterCard(title: MockTitles.single)
        .padding()
        .background(StreamifyColors.background)
}
