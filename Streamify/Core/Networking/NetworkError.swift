import Foundation

enum NetworkError: LocalizedError {

    case invalidURL
    case invalidResponse
    case statusCode(Int)
    case decodingFailed
    case noData

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .invalidResponse:
            return "Invalid server response"
        case .statusCode(let code):
            return "Server returned status code \(code)"
        case .decodingFailed:
            return "Failed to decode response"
        case .noData:
            return "No data received"
        }
    }
}
