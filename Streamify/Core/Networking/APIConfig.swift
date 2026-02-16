import Foundation

struct APIConfig: Decodable {

    let tmdbBaseURL: String
    let tmdbAPIKey: String
    let youtubeBaseURL: String
    let youtubeAPIKey: String
    let youtubeSearchURL: String

    static let shared: APIConfig = {
        guard
            let url = Bundle.main.url(forResource: "APIConfig", withExtension: "json"),
            let data = try? Data(contentsOf: url),
            let config = try? JSONDecoder().decode(APIConfig.self, from: data)
        else {
            fatalError("❌ APIConfig.json missing or invalid")
        }
        return config
    }()
}
