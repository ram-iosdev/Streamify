import Foundation

protocol NetworkClientProtocol {
    func request<T: Decodable>(_ type: T.Type, endpoint: Endpoint) async throws -> T
}

final class NetworkClient: NetworkClientProtocol {

    static let shared = NetworkClient()
    private init() {}

    func request<T: Decodable>(
        _ type: T.Type,
        endpoint: Endpoint
    ) async throws -> T {

        guard let url = endpoint.url else {
            throw NetworkError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.statusCode(httpResponse.statusCode)
        }

        guard !data.isEmpty else {
            throw NetworkError.noData
        }

        do {
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            return try decoder.decode(T.self, from: data)
        } catch {
            throw NetworkError.decodingFailed
        }
    }
}
