import SwiftUI

struct NetflixSearchBar: View {

    @Binding var text: String
    @FocusState private var focused: Bool

    var body: some View {
        HStack {
            Image(systemName: StreamifyIcons.search)
                .foregroundColor(StreamifyColors.textMuted)

            TextField("Search movies, TV shows...", text: $text)
                .focused($focused)
                .foregroundColor(.white)
                .font(StreamifyFont.body)

            if focused && !text.isEmpty {
                Button {
                    text = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(StreamifyColors.textMuted)
                }
            }
        }
        .padding(StreamifySpacing.sm)
        .background(StreamifyColors.surface)
        .clipShape(RoundedRectangle(cornerRadius: 6))
        .padding(.horizontal, StreamifySpacing.screenHorizontal)
    }
}

#Preview {
    @Previewable @State var text = ""

    NetflixSearchBar(text: $text)
        .padding()
        .background(StreamifyColors.background)
}
