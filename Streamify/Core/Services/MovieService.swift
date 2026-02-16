import Foundation

final class MovieService: MovieServiceProtocol {

    private let network: NetworkClientProtocol

    init(network: NetworkClientProtocol = NetworkClient.shared) {
        self.network = network
    }

    func trendingMovies() async throws -> [Title] {
        try await fetch(.trendingMovies)
    }

    func trendingTV() async throws -> [Title] {
        try await fetch(.trendingTV)
    }

    func topRatedMovies() async throws -> [Title] {
        try await fetch(.topRatedMovies)
    }

    func topRatedTV() async throws -> [Title] {
        try await fetch(.topRatedTV)
    }

    func upcomingMovies() async throws -> [Title] {
        try await fetch(.upcomingMovies)
    }

    func search(media: String, query: String) async throws -> [Title] {
        try await fetch(.search(media: media, query: query))
    }

    // ✅ SIMILAR TITLES
    func similarTitles(
        id: Int,
        isMovie: Bool
    ) async throws -> [Title] {

        let endpoint: Endpoint = isMovie
            ? .similarMovies(id: id)
            : .similarTV(id: id)

        return try await fetch(endpoint)
    }

    // MARK: - Helper
    private func fetch(_ endpoint: Endpoint) async throws -> [Title] {
        let response = try await network.request(
            TMDBResponse<Title>.self,
            endpoint: endpoint
        )
        return response.results
    }
}
