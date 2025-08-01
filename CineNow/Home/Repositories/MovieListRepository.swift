//
//  MediaListRepository.swift
//  CineNow
//
//  Created by tarek ahmed on 22/07/2025.
//

import Foundation

class MovieListRepository {
    private var tmdbManager: TMDBManager
    
    init() {
        tmdbManager = TMDBManager()
    }
}

extension MovieListRepository {
    
    func getUpcomingMovies(page:Int) async throws -> [MovieItem] {
        let movieResponse = try await tmdbManager.initRequest(with: MovieListRequest.upcomingMovies(page: page) ,type: MovieResponse.self)
        let movies = movieResponse.results
        return movies
    }
    
    func getPopularMovies(page:Int) async throws -> [MovieItem] {
        let movieResponse = try await tmdbManager.initRequest(with: MovieListRequest.popularMovies(page: page) ,type: MovieResponse.self)
        let movies = movieResponse.results
        return movies
    }
    
    func getTrendingMovies(page:Int) async throws -> [MovieItem] {
        let movieResponse = try await tmdbManager.initRequest(with: MovieListRequest.trendingMovies(page: page) ,type: MovieResponse.self)
        let movies = movieResponse.results
        return movies
    }
}

