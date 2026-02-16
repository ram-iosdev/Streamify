import Foundation
import Observation

@Observable
final class HomeViewModel {

    enum State {
        case idle
        case loading
        case loaded
        case failed(String)
    }

    var state: State = .idle

    // MARK: - Data
    var hero: Title?
    var heroTrailerId: String?

    var trendingMovies: [Title] = []
    var trendingTV: [Title] = []
    var topRatedMovies: [Title] = []
    var topRatedTV: [Title] = []

    // MARK: - Dependencies
    private let movieService: MovieServiceProtocol
    private let youtubeService: YoutubeServiceProtocol

    // ✅ REQUIRED INIT
    init(
        movieService: MovieServiceProtocol,
        youtubeService: YoutubeServiceProtocol
    ) {
        self.movieService = movieService
        self.youtubeService = youtubeService
    }

    @MainActor
    func load() async {

        guard case .idle = state else { return }
        state = .loading

        do {
            async let movies = movieService.trendingMovies()
            async let tv = movieService.trendingTV()
            async let topMovies = movieService.topRatedMovies()
            async let topTV = movieService.topRatedTV()

            trendingMovies = try await movies
            trendingTV = try await tv
            topRatedMovies = try await topMovies
            topRatedTV = try await topTV

            hero = trendingMovies.randomElement()

            if let hero {
                heroTrailerId = try await youtubeService.fetchTrailer(
                    for: hero.displayTitle
                )
            }

            state = .loaded
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
