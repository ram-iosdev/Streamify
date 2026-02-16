import SwiftData
import Foundation

@Model
final class Title: Identifiable, Decodable {

    @Attribute(.unique) var id: Int

    var title: String?
    var name: String?
    var overview: String?
    var posterPath: String?
    var backdropPath: String?
    var mediaType: String?
    var releaseDate: String?
    var voteAverage: Double?

    init(
        id: Int,
        title: String? = nil,
        name: String? = nil,
        overview: String? = nil,
        posterPath: String? = nil,
        backdropPath: String? = nil,
        mediaType: String? = nil,
        releaseDate: String? = nil,
        voteAverage: Double? = nil
    ) {
        self.id = id
        self.title = title
        self.name = name
        self.overview = overview
        self.posterPath = posterPath
        self.backdropPath = backdropPath
        self.mediaType = mediaType
        self.releaseDate = releaseDate
        self.voteAverage = voteAverage
    }

    var displayTitle: String {
        title ?? name ?? "Unknown"
    }

    var posterURL: String? {
        posterPath.map { "https://image.tmdb.org/t/p/w500\($0)" }
    }

    enum CodingKeys: String, CodingKey {
        case id, title, name, overview, posterPath, backdropPath
        case mediaType, releaseDate, voteAverage
    }

    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.id = try container.decode(Int.self, forKey: .id)
        self.title = try container.decodeIfPresent(String.self, forKey: .title)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.overview = try container.decodeIfPresent(String.self, forKey: .overview)
        self.posterPath = try container.decodeIfPresent(String.self, forKey: .posterPath)
        self.backdropPath = try container.decodeIfPresent(String.self, forKey: .backdropPath)
        self.mediaType = try container.decodeIfPresent(String.self, forKey: .mediaType)
        self.releaseDate = try container.decodeIfPresent(String.self, forKey: .releaseDate)
        self.voteAverage = try container.decodeIfPresent(Double.self, forKey: .voteAverage)
    }
}

extension Title {

    var isMovie: Bool {
        mediaType == "movie"
    }
}
