import Foundation

enum Endpoint {

    // MARK: - TMDB
    case trendingMovies
    case trendingTV
    case topRatedMovies
    case topRatedTV
    case upcomingMovies
    case search(media: String, query: String)

    // ✅ SIMILAR
    case similarMovies(id: Int)
    case similarTV(id: Int)

    // MARK: - YouTube
    case youtubeTrailer(query: String)

    var url: URL? {
        switch self {

        // MARK: - TMDB
        case .trendingMovies:
            return tmdbURL(path: "/3/trending/movie/day")

        case .trendingTV:
            return tmdbURL(path: "/3/trending/tv/day")

        case .topRatedMovies:
            return tmdbURL(path: "/3/movie/top_rated")

        case .topRatedTV:
            return tmdbURL(path: "/3/tv/top_rated")

        case .upcomingMovies:
            return tmdbURL(path: "/3/movie/upcoming")

        case .search(let media, let query):
            return tmdbURL(
                path: "/3/search/\(media)",
                queryItems: [
                    URLQueryItem(name: "query", value: query)
                ]
            )

        // ✅ SIMILAR ENDPOINTS
        case .similarMovies(let id):
            return tmdbURL(path: "/3/movie/\(id)/similar")

        case .similarTV(let id):
            return tmdbURL(path: "/3/tv/\(id)/similar")

        // MARK: - YouTube
        case .youtubeTrailer(let query):
            return youtubeURL(query: query)
        }
    }

    // MARK: - Helpers
    private func tmdbURL(
        path: String,
        queryItems: [URLQueryItem] = []
    ) -> URL? {

        var items = queryItems
        items.append(
            URLQueryItem(
                name: "api_key",
                value: APIConfig.shared.tmdbAPIKey
            )
        )

        return URL(string: APIConfig.shared.tmdbBaseURL)?
            .appending(path: path)
            .appending(queryItems: items)
    }

    private func youtubeURL(query: String) -> URL? {
        let searchQuery = "\(query) trailer"

        return URL(string: APIConfig.shared.youtubeSearchURL)?
            .appending(queryItems: [
                URLQueryItem(name: "q", value: searchQuery),
                URLQueryItem(name: "key", value: APIConfig.shared.youtubeAPIKey)
            ])
    }
}
