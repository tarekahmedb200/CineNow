//
//  TVShowFavouriteRepository.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation

class TVShowFavouriteRepository {
    private var tmdbManager: TMDBManager
    
    init() {
        tmdbManager = TMDBManager()
    }
}

extension TVShowFavouriteRepository {
    
    // MARK: - Movie Favorites
    func addTVShowToFavourites(accountID: Int, tvShowID: Int) async throws -> MediaFavouriteResponseEntity {
        let requestEntity = MediaFavouriteRequestEntity(
            mediaType: MediaType.tvShow.rawValue,
            mediaId: tvShowID,
            favorite: true
        )
        
        return try await tmdbManager.initRequest(
            with: TVShowFavouriteRequest.tvShowAddFavourite(
                accountID: accountID,
                mediaFavouriteRequestEntity: requestEntity
            ),
            type: MediaFavouriteResponseEntity.self
        )
    }
    
    func removeTVShowFromFavourites(accountID: Int, tvShowID: Int) async throws -> MediaFavouriteResponseEntity {
        let requestEntity = MediaFavouriteRequestEntity(
            mediaType: MediaType.movie.rawValue,
            mediaId: tvShowID,
            favorite: false
        )
        
        return try await tmdbManager.initRequest(
            with: TVShowFavouriteRequest.tvShowRemoveFavourite(
                accountID: accountID,
                mediaFavouriteRequestEntity: requestEntity
            ),
            type: MediaFavouriteResponseEntity.self
        )
    }
    
    func getFavoriteTVShows(accountID: Int,page:Int) async throws -> [TVShowItem] {
        return try await tmdbManager.initRequest(
            with: TVShowFavouriteRequest.getFavoriteTVShows(accountID: accountID,page: page),
            type: TVShowResponse.self
        ).results
    }
    
    
    func getFavoriteTVShowsTotalCount(accountID: Int) async throws -> Int {
        return try await tmdbManager.initRequest(
            with: TVShowFavouriteRequest.getFavoriteTVShows(accountID: accountID,page: 1),
            type: TVShowResponse.self
        ).totalResults
    }
}
