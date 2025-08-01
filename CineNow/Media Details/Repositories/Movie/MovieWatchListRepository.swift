//
//  MovieWatchListRepository.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation

class MovieWatchListRepository {
    private var tmdbManager: TMDBManager
    
    init() {
        tmdbManager = TMDBManager()
    }
}

extension MovieWatchListRepository {
    
    // MARK: - Movie Watchlist
    func addMovieToWatchlist(accountID: Int, movieID: Int) async throws -> MediaWatchListResponseEntity {
        let requestEntity = MediaWatchListRequestEntity(
            mediaType: MediaType.movie.rawValue,
            mediaId: movieID,
            watchlist: true
        )
        
        return try await tmdbManager.initRequest(
            with: MovieAddWatchListRequest.movieAddWatchList(
                accountID: accountID,
                mediaWatchListRequestEntity: requestEntity
            ),
            type: MediaWatchListResponseEntity.self
        )
    }
    
    func removeMovieFromWatchlist(accountID: Int, movieID: Int) async throws -> MediaWatchListResponseEntity {
        let requestEntity = MediaWatchListRequestEntity(
            mediaType: MediaType.movie.rawValue,
            mediaId: movieID,
            watchlist: false
        )
        
        return try await tmdbManager.initRequest(
            with: MovieAddWatchListRequest.movieRemoveWatchList(
                accountID: accountID,
                mediaWatchListRequestEntity: requestEntity
            ),
            type: MediaWatchListResponseEntity.self
        )
    }
    
    func getWatchlistMovies(accountID: Int,page:Int) async throws -> [MovieItem] {
        return try await tmdbManager.initRequest(
            with: MovieAddWatchListRequest.getWatchListMovies(accountID: accountID,page: page),
            type: MovieResponse.self
        ).results
    }
    
    func getWatchlistMovieTotalCount(accountID: Int) async throws -> Int {
        return try await tmdbManager.initRequest(
            with: MovieAddWatchListRequest.getWatchListMovies(accountID: accountID,page: 1),
            type: MovieResponse.self
        ).totalResults
    }
    
}
