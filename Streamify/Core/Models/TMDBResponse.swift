import Foundation

struct TMDBResponse<T: Decodable>: Decodable {
    let page: Int?
    let results: [T]
    let totalPages: Int?
    let totalResults: Int?
}
