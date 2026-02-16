import Foundation

struct YoutubeSearchResponse: Decodable {
    let items: [YoutubeItem]
}

struct YoutubeItem: Decodable {
    let id: YoutubeID
}

struct YoutubeID: Decodable {
    let kind: String?
    let videoId: String?
}
