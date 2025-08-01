//
//  Movie.swift
//  CineNow
//
//  Created by tarek ahmed on 22/07/2025.
//

import Foundation

struct MovieResponse: Codable {
    let page: Int
    let results: [MovieItem]
    let totalResults: Int
    
    enum CodingKeys: String ,CodingKey {
        case page
        case results
        case totalResults = "total_results"
    }
}

// MARK: - Movie Model
struct MovieItem: Codable , Identifiable , Equatable , Hashable {
    let backdropPath: String?
    let genreIDs: [Int]
    let id: Int
    let overview: String
    let ranking : Double
    let posterPath: String?
    let releaseDate: String
    let title: String
    
    enum CodingKeys: String, CodingKey {
        case backdropPath = "backdrop_path"
        case genreIDs = "genre_ids"
        case id
        case overview
        case posterPath = "poster_path"
        case releaseDate = "release_date"
        case title
        case ranking = "vote_average"
    }
    
    func getPosterURL(with imageSize : ImageSizeUrls) -> URL? {
        guard let posterPath = posterPath else { return nil }
        let URLString = "\(APIConstants.imageHost)\(imageSize.rawValue)\(posterPath)"
        return URL(string: URLString)
    }
    
    var rankingInt : Int {
        return Int(ranking)
    }
    
    var movieGenres : [String] {
        return Genre.names(for: genreIDs)
    }
}

extension MovieItem {
    static let mockMovies: [MovieItem] = [
        MovieItem(
            backdropPath: "/1E5baAaEse26fej7uHcjOgEE2t2.jpg",
            genreIDs: [28, 12, 878],
            id: 550,
            overview: "An insomniac office worker and a devil-may-care soapmaker form an underground fight club that evolves into something much, much more.",
            ranking: 6.1,
            posterPath: "/pB8BM7pdSp6B6Ih7QZ4DrQ3PmJK.jpg",
            releaseDate: "1999-10-15",
            title: "Fight Club a very a very a vraiment long title to test the truncation functionality in the UI"
        ),
        MovieItem(
            backdropPath: "/suaEOtk1N1sgg2MTM7oZd2cfVp3.jpg",
            genreIDs: [53, 80],
            id: 155,
            overview: "During the 1980s, a failed stand-up comedian is driven insane and turns to a life of crime and chaos in Gotham City while becoming an infamous psychopathic crime figure.",
            ranking: 5,
            posterPath: "/udDclJoHjfjb8Ekgsd4FDteOkCU.jpg",
            releaseDate: "2019-10-04",
            title: "Joker"
        ),
        MovieItem(
            backdropPath: "/cinER0ESG0eJ49kXlExM0MEWGxW.jpg",
            genreIDs: [28, 18, 80],
            id: 278,
            overview: "Framed in the 1940s for the double murder of his wife and her lover, upstanding banker Andy Dufresne begins a new life at the Shawshank State Penitentiary.",
            ranking: 5,
            posterPath: "/q6y0Go1tsGEsmtFryDOJo3dEmqu.jpg",
            releaseDate: "1994-09-23",
            title: "The Shawshank Redemption"
        ),
        MovieItem(
            backdropPath: "/Ab8mkHmkYADjU7wQiOkia9BzGvS.jpg",
            genreIDs: [16, 18, 10751],
            id: 129,
            overview: "A young lion prince is cast out of his pride by his cruel uncle, who claims he killed his father. While the uncle rules with an iron paw, the prince grows up beyond the Savannah.",
            ranking: 8,
            posterPath: "/sKCr78MXSLixwmZ8DyJLrpMsd15.jpg",
            releaseDate: "1994-06-24",
            title: "The Lion King"
        ),
        MovieItem(
            backdropPath: "/dIWwZW7dJJtqC6CgWzYkNVKIUm8.jpg",
            genreIDs: [10749, 18],
            id: 11036,
            overview: "A poor young English boy named Jack and his widowed mother try to get by one winter. When Jack's mother falls seriously ill, Jack trades his cow for magic beans.",
            ranking: 4,
            posterPath: "/6FfCtAuVAW8XJjZ7eWeLibRLWTw.jpg",
            releaseDate: "1997-12-19",
            title: "Titanic"
        ),
        MovieItem(
            backdropPath: "/vxJ08SvwomfKbpboCWynC3uqUg4.jpg",
            genreIDs: [14, 28, 12],
            id: 19995,
            overview: "In the 22nd century, a paraplegic Marine is dispatched to the moon Pandora on a unique mission, but becomes torn between following orders and protecting an alien civilization.",
            ranking: 7,
            posterPath: "/jRXYjXNq0Cs2TcJjLkki24MLp7u.jpg",
            releaseDate: "2009-12-18",
            title: "Avatar"
        ),
        MovieItem(
            backdropPath: "/hZkgoQYus5vegHoetLkCJzb17zJ.jpg",
            genreIDs: [18, 80],
            id: 238,
            overview: "Spanning the years 1945 to 1955, a chronicle of the fictional Italian-American Corleone crime family. When organized crime family patriarch, Vito Corleone barely survives an attempt on his life, his youngest son, Michael steps in to take care of the would-be killers.",
            ranking: 4,
            posterPath: "/3bhkrj58Vtu7enYsRolD1fZdja1.jpg",
            releaseDate: "1972-03-24",
            title: "The Godfather"
        ),
        MovieItem(
            backdropPath: "/kXfqcdQKsToO0OUXHcrrNCHDBzO.jpg",
            genreIDs: [18, 80],
            id: 240,
            overview: "In the continuing saga of the Corleone crime family, a young Vito Corleone grows up in Sicily and in 1910s New York. In the 1950s, Michael Corleone attempts to expand the family business into Las Vegas, Hollywood and Cuba.",
            ranking: 3,
            posterPath: "/hek3koDUyRQk7FIhPXsa6mT2Zc3.jpg",
            releaseDate: "1974-12-20",
            title: "The Godfather Part II"
        )
    ]
}

