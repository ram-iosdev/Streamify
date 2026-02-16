import Foundation
import Observation
import SwiftData

@Observable
@MainActor
final class TitleDetailViewModel {

    // MARK: - State
    enum State {
        case idle
        case loading
        case loaded
        case failed(String)
    }

    var state: State = .idle

    // MARK: - Data
    let title: Title
    var trailerId: String?
    var similar: [Title] = []

    // MARK: - Dependencies
    private let youtubeService: YoutubeServiceProtocol
    private let movieService: MovieServiceProtocol
    private let context: ModelContext

    // MARK: - Init
    init(
        title: Title,
        youtubeService: YoutubeServiceProtocol,
        movieService: MovieServiceProtocol,
        context: ModelContext
    ) {
        self.title = title
        self.youtubeService = youtubeService
        self.movieService = movieService
        self.context = context
    }

    // MARK: - Load Trailer + Similar
    func load() async {

        guard case .idle = state else { return }
        state = .loading

        do {
            // 🔑 Resolve media type SAFELY (fixes Upcoming issue)
            let isMovie = title.mediaType == "movie"

            async let trailer = youtubeService.fetchTrailer(
                for: title.displayTitle
            )

            async let similarTitles = movieService.similarTitles(
                id: title.id,
                isMovie: isMovie
            )

            trailerId = try await trailer
            similar = try await similarTitles

            state = .loaded

        } catch {
            state = .failed(error.localizedDescription)
        }
    }

    // MARK: - Continue Watching

    func updateProgress(_ progress: Double) {
        if progress >= 0.95 {
            deleteContinueWatching()
        } else {
            saveProgress(progress)
        }
    }

    private func saveProgress(_ progress: Double) {
        if let item = fetchContinueWatching() {
            item.progress = progress
        } else {
            context.insert(
                ContinueWatching(
                    id: title.id,
                    progress: progress
                )
            )
        }
    }

    private func deleteContinueWatching() {
        if let item = fetchContinueWatching() {
            context.delete(item)
        }
    }

    private func fetchContinueWatching() -> ContinueWatching? {

        // ✅ REQUIRED: capture value for SwiftData predicate
        let id = title.id

        let descriptor = FetchDescriptor<ContinueWatching>(
            predicate: #Predicate { $0.id == id }
        )

        return try? context.fetch(descriptor).first
    }
}
