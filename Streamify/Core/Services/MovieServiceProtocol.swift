import Foundation

protocol MovieServiceProtocol {

    func trendingMovies() async throws -> [Title]
    func trendingTV() async throws -> [Title]

    func topRatedMovies() async throws -> [Title]
    func topRatedTV() async throws -> [Title]

    func upcomingMovies() async throws -> [Title]

    func search(media: String, query: String) async throws -> [Title]

    // ✅ ADD THIS
    func similarTitles(
        id: Int,
        isMovie: Bool
    ) async throws -> [Title]
}
