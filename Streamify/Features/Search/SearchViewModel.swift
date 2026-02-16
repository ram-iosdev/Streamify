import Foundation
import Observation

@Observable
final class SearchViewModel {

    // MARK: - State
    enum State {
        case idle
        case loading
        case loaded
        case failed(String)
    }

    var state: State = .idle

    // MARK: - Input
    var query: String = ""

    // MARK: - Output
    var results: [Title] = []

    // MARK: - Dependencies
    private let movieService: MovieServiceProtocol

    init(movieService: MovieServiceProtocol) {
        self.movieService = movieService
    }

    // MARK: - Search
    @MainActor
    func search() async {

        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            results = []
            state = .idle
            return
        }

        state = .loading

        do {
            results = try await movieService.search(
                media: "movie",
                query: trimmed
            )
            state = .loaded
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
