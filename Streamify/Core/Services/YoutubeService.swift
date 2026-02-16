import Foundation

protocol YoutubeServiceProtocol {
    func fetchTrailer(for title: String) async throws -> String
}

@MainActor
final class YoutubeService: YoutubeServiceProtocol {

    private let network: NetworkClientProtocol

    init(network: NetworkClientProtocol = NetworkClient.shared) {
        self.network = network
    }

    func fetchTrailer(for title: String) async throws -> String {

        let response = try await network.request(
            YoutubeSearchResponse.self,
            endpoint: .youtubeTrailer(query: title)
        )

        guard let videoId = response.items.first?.id.videoId else {
            throw NetworkError.noData
        }

        return videoId
    }
}
