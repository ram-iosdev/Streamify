import Foundation
import Observation

@Observable
final class UpcomingViewModel {

    // MARK: - State
    enum State {
        case idle
        case loading
        case loaded
        case failed(String)
    }

    var state: State = .idle

    // MARK: - Data
    var movies: [Title] = []

    // MARK: - Dependency
    private let movieService: MovieServiceProtocol

    // MARK: - Init
    init(movieService: MovieServiceProtocol) {
        self.movieService = movieService
    }

    // MARK: - Load
    @MainActor
    func load() async {

        guard case .idle = state else { return }
        state = .loading

        do {
            movies = try await movieService.upcomingMovies()
            state = .loaded
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
