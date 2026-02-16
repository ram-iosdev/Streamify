import SwiftUI

struct HeroBanner: View {

    let title: Title
    let trailerId: String?

    @State private var isMuted = true
    @State private var isPlaying = true

    init(
        title: Title,
        trailerId: String? = nil
    ) {
        self.title = title
        self.trailerId = trailerId
    }

    var body: some View {
        ZStack {

            // 🎞 Trailer OR Poster
            if let trailerId {
                YoutubePlayerView(
                    videoId: trailerId,
                    isMuted: isMuted,
                    isPlaying: isPlaying,
                    onProgress: { _ in },
                )
                .ignoresSafeArea()
                .onTapGesture {
                    isPlaying.toggle()   // ▶️ Tap to pause/play
                }
            } else {
                AsyncImage(url: URL(string: title.posterURL ?? "")) { img in
                    img
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    Color.black
                }
            }

            // 🌑 Gradient
            LinearGradient(
                colors: [.clear, StreamifyColors.background],
                startPoint: .top,
                endPoint: .bottom
            )

            // 🔇 Mute Button
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Button {
                        isMuted.toggle()
                    } label: {
                        Image(systemName: isMuted
                              ? "speaker.slash.fill"
                              : "speaker.wave.2.fill")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                        .padding(10)
                        .background(.black.opacity(0.6))
                        .clipShape(Circle())
                    }
                    .padding()
                }
            }
        }
        .frame(height: 520)
        .clipped()
    }
}

#Preview {
    HeroBanner(
        title: MockTitles.single,
        trailerId: nil
    )
}
