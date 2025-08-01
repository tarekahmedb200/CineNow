//
//  MovieDetails.swift
//  CineNow
//
//  Created by tarek ahmed on 27/07/2025.
//

import Foundation

struct MovieDetails: Codable {
    let backdropPath: String?
    let budget: Int
    let genres: [GenreDetails]
    let id: Int
    let originalTitle: String
    let overview: String
    let popularity: Double
    let posterPath: String?
    let productionCompanies: [ProductionCompany]
    let releaseDate: String
    let runtime: Int?
    let title: String
    let video: Bool
    let voteAverage: Double
    let voteCount: Int
    
    enum CodingKeys: String, CodingKey {
        case backdropPath = "backdrop_path"
        case budget
        case genres
        case id
        case originalTitle = "original_title"
        case overview
        case popularity
        case posterPath = "poster_path"
        case productionCompanies = "production_companies"
        case releaseDate = "release_date"
        case runtime
        case title
        case video
        case voteAverage = "vote_average"
        case voteCount = "vote_count"
    }
    
    
    func getPosterURL(with imageSize : ImageSizeUrls) -> URL? {
        guard let posterPath = posterPath else { return nil }
        let URLString = "\(APIConstants.imageHost)\(imageSize.rawValue)\(posterPath)"
        return URL(string: URLString)
    }
    
    var genresNames: [String] {
        return genres.map(\.name)
    }
    
}

struct GenreDetails: Codable {
    let id: Int
    let name: String
}

struct ProductionCompany: Codable {
    let id: Int
    let logoPath: String?
    let name: String
    let originCountry: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case logoPath = "logo_path"
        case name
        case originCountry = "origin_country"
    }
}

extension MovieDetails {
    
   static let mockMovieDetails: [MovieDetails] = [
        MovieDetails(
            backdropPath: "/path/to/backdrop1.jpg",
            budget: 150000000,
            genres: [
                GenreDetails(id: 28, name: "Action"),
                GenreDetails(id: 12, name: "Adventure")
            ],
            id: 101,
            originalTitle: "Original Title 1",
            overview: "This is the overview of movie 1.",
            popularity: 123.45,
            posterPath: "/path/to/poster1.jpg",
            productionCompanies: [
                ProductionCompany(id: 1, logoPath: "/logo1.png", name: "Marvel Studios", originCountry: "US")
            ],
            releaseDate: "2025-07-25",
            runtime: 120,
            title: "Mock Movie 1",
            video: false,
            voteAverage: 7.8,
            voteCount: 1543
        ),
        MovieDetails(
            backdropPath: "/path/to/backdrop2.jpg",
            budget: 90000000,
            genres: [
                GenreDetails(id: 35, name: "Comedy"),
                GenreDetails(id: 18, name: "Drama")
            ],
            id: 102,
            originalTitle: "Original Title 2",
            overview: "This is the overview of movie 2.",
            popularity: 89.0,
            posterPath: "/path/to/poster2.jpg",
            productionCompanies: [
                ProductionCompany(id: 2, logoPath: "/logo2.png", name: "Pixar", originCountry: "US"),
                ProductionCompany(id: 3, logoPath: nil, name: "A24", originCountry: "US")
            ],
            releaseDate: "2024-12-15",
            runtime: 95,
            title: "Mock Movie 2",
            video: false,
            voteAverage: 8.3,
            voteCount: 2087
        )
    ]
}
