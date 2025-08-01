//
//  TVShowDetails.swift
//  CineNow
//
//  Created by tarek ahmed on 30/07/2025.
//

import Foundation

// MARK: - TV Show
struct TVShowDetails : Codable {
    let backdropPath: String?
    let episodeRunTime: [Int]
    let firstAirDate: String?
    let genres: [GenreDetails]
    let id: Int
    let lastAirDate: String?
    let name: String
    let numberOfEpisodes: Int
    let numberOfSeasons: Int
    let originalName: String
    let overview: String
    let popularity: Double
    let posterPath: String?
    let productionCompanies: [ProductionCompany]
    let type: String
    let voteAverage: Double
    let voteCount: Int
    
    enum CodingKeys: String, CodingKey {
        case backdropPath = "backdrop_path"
        case episodeRunTime = "episode_run_time"
        case firstAirDate = "first_air_date"
        case genres, id
        case lastAirDate = "last_air_date"
        case name
        case numberOfEpisodes = "number_of_episodes"
        case numberOfSeasons = "number_of_seasons"
        case originalName = "original_name"
        case overview, popularity
        case posterPath = "poster_path"
        case productionCompanies = "production_companies"
        case type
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


