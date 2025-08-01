//
//  MovieFavouriteRepository.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation

class MovieFavouriteRepository {
    private var tmdbManager: TMDBManager
    
    init() {
        tmdbManager = TMDBManager()
    }
}

extension MovieFavouriteRepository {
    
    // MARK: - Movie Favorites
    func addMovieToFavourites(accountID: Int, movieID: Int) async throws -> MediaFavouriteResponseEntity {
        let requestEntity = MediaFavouriteRequestEntity(
            mediaType: MediaType.movie.rawValue,
            mediaId: movieID,
            favorite: true
        )
        
        return try await tmdbManager.initRequest(
            with: MovieFavouriteRequest.movieAddFavourite(
                accountID: accountID,
                mediaFavouriteRequestEntity: requestEntity
            ),
            type: MediaFavouriteResponseEntity.self
        )
    }
    
    func removeMovieFromFavourites(accountID: Int, movieID: Int) async throws -> MediaFavouriteResponseEntity {
        let requestEntity = MediaFavouriteRequestEntity(
            mediaType: MediaType.movie.rawValue,
            mediaId: movieID,
            favorite: false
        )
        
        return try await tmdbManager.initRequest(
            with: MovieFavouriteRequest.movieRemoveFavourite(
                accountID: accountID,
                mediaFavouriteRequestEntity: requestEntity
            ),
            type: MediaFavouriteResponseEntity.self
        )
    }
    
    func getFavoriteMovies(accountID: Int,page:Int) async throws -> [MovieItem] {
        return try await tmdbManager.initRequest(
            with: MovieFavouriteRequest.getFavoriteMovies(accountID: accountID,page: page),
            type: MovieResponse.self
        ).results
    }
    
    func getFavoriteMoviesTotalCount(accountID: Int) async throws -> Int {
        return try await tmdbManager.initRequest(
            with: MovieFavouriteRequest.getFavoriteMovies(accountID: accountID,page: 1),
            type: MovieResponse.self
        ).totalResults
    }
}
