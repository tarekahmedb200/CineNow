//
//  BrowseRepository.swift
//  CineNow
//
//  Created by tarek ahmed on 29/07/2025.
//

import Foundation

class BrowseRepository {
    let tmdbManager : TMDBManager
    
    init() {
        self.tmdbManager = TMDBManager()
    }
}

extension BrowseRepository {
    
    func getPopularMovies() async throws -> [MovieItem] {
        let movieResponse = try await tmdbManager.initRequest(with: MovieListRequest.popularMovies(page: 1) ,type: MovieResponse.self)
        let movies = movieResponse.results
        return movies
    }
    
    func searchMovies(query: String,page:Int) async throws -> [MovieItem] {
        let movieResponse = try await tmdbManager.initRequest(with: SearchMovieRequest.searchMovie(query: query, page: page) ,type: MovieResponse.self)
        let movies = movieResponse.results
        return movies
    }
    
    func searchTVShow(query: String,page:Int) async throws -> [TVShowItem] {
        let tVShowResponse = try await tmdbManager.initRequest(with: SearchTVShowRequest.searchTVShow(query: query, page: page) ,type: TVShowResponse.self)
        let tvShows = tVShowResponse.results
        return tvShows
    }
    
    func searchPersons(query: String,page:Int) async throws -> [PersonItem] {
        let personResponse = try await tmdbManager.initRequest(with: SearchPersonRequest.searchPerson(query: query, page: page) ,type: PersonResponse.self)
        let persons = personResponse.results
        return persons
    }
    
}
