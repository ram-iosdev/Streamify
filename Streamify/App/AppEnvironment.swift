import Foundation

@MainActor
final class AppEnvironment {

    static let shared = AppEnvironment()

    // MARK: - Services
    let movieService: MovieServiceProtocol
    let youtubeService: YoutubeServiceProtocol

    private init() {
        self.movieService = MovieService()
        self.youtubeService = YoutubeService()
    }
}
