import Foundation

enum MockTitles {

    static let trending: [Title] = [
        Title(
            id: 101,
            title: "The Dark Knight",
            overview: "Batman raises the stakes in his war on crime.",
            posterPath: "/qJ2tW6WMUDux911r6m7haRef0WH.jpg",
            voteAverage: 9.0
        ),
        Title(
            id: 102,
            title: "Inception",
            overview: "A thief who steals corporate secrets through dream-sharing technology.",
            posterPath: "/rjkmN1dniUHVYAtwuV3Tji7FsDO.jpg",
            voteAverage: 8.8
        ),
        Title(
            id: 103,
            title: "Pulp Fiction",
            overview: "The lives of two mob hitmen intertwine in four tales of violence.",
            posterPath: "/8UlWHLMpgZm9bx6QYh0NFoq67TZ.jpg",
            voteAverage: 8.9
        )
    ]

    static let hero: Title = trending.first!

    static let empty: [Title] = []

    static let single: Title = Title(
        id: 999,
        title: "Breaking Bad",
        overview: "A chemistry teacher turned meth producer.",
        posterPath: "/ggFHVNu6YYI5L9pCfOacjizRGt.jpg",
        voteAverage: 9.5
    )
}
