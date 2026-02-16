//import SwiftUI
//import YouTubeiOSPlayerHelper
//
//struct YoutubePlayerView: UIViewRepresentable {
//
//    let videoId: String
//
//    func makeUIView(context: Context) -> YTPlayerView {
//        let playerView = YTPlayerView()
//
//        let playerVars: [AnyHashable: Any] = [
//            "playsinline": 1,
//            "controls": 1,
//            "autoplay": 0,
//            "rel": 0,
//            "modestbranding": 1,
//            "showinfo": 0
//        ]
//
//        playerView.load(
//            withVideoId: videoId,
//            playerVars: playerVars
//        )
//
//        return playerView
//    }
//
//    func updateUIView(_ uiView: YTPlayerView, context: Context) {
//        // Intentionally left blank
//    }
//}



import SwiftUI
import YouTubeiOSPlayerHelper

struct YoutubePlayerView: UIViewRepresentable {

    let videoId: String
    let isMuted: Bool
    let isPlaying: Bool
    let onProgress: (Double) -> Void   // 0.0 → 1.0

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIView(context: Context) -> YTPlayerView {
        let player = YTPlayerView()
        player.delegate = context.coordinator

        let vars: [AnyHashable: Any] = [
            "playsinline": 1,
            "controls": 0,
            "autoplay": 1,
            "mute": isMuted ? 1 : 0,
            "rel": 0
        ]

        player.load(
            withVideoId: videoId,
            playerVars: vars
        )

        context.coordinator.player = player
        return player
    }

    func updateUIView(_ uiView: YTPlayerView, context: Context) {
        isPlaying ? uiView.playVideo() : uiView.pauseVideo()
    }

    // MARK: - Coordinator

    final class Coordinator: NSObject, YTPlayerViewDelegate {

        let parent: YoutubePlayerView
        weak var player: YTPlayerView?

        private let estimatedDuration: Float = 120  // good UX fallback

        init(_ parent: YoutubePlayerView) {
            self.parent = parent
        }

        func playerView(
            _ playerView: YTPlayerView,
            didPlayTime playTime: Float
        ) {
            let progress = min(Double(playTime / estimatedDuration), 1)
            parent.onProgress(progress)
        }
    }
}
