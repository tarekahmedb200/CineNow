//
//  TVShowWatchListRepository.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation


class TVShowWatchListRepository {
    private var tmdbManager: TMDBManager
    
    init() {
        tmdbManager = TMDBManager()
    }
}

extension TVShowWatchListRepository {
    
    // MARK: - Movie Watchlist
    func addTVShowToWatchlist(accountID: Int, tvShowID: Int) async throws -> MediaWatchListResponseEntity {
        let requestEntity = MediaWatchListRequestEntity(
            mediaType: MediaType.tvShow.rawValue,
            mediaId: tvShowID,
            watchlist: true
        )
        
        return try await tmdbManager.initRequest(
            with: TVShowAddWatchListRequest.tvShowAddWatchList(
                accountID: accountID,
                mediaWatchListRequestEntity: requestEntity
            ),
            type: MediaWatchListResponseEntity.self
        )
    }
    
    func removeTVShowFromWatchlist(accountID: Int, tvShowID: Int) async throws -> MediaWatchListResponseEntity {
        let requestEntity = MediaWatchListRequestEntity(
            mediaType: MediaType.tvShow.rawValue,
            mediaId: tvShowID,
            watchlist: false
        )
        
        return try await tmdbManager.initRequest(
            with: TVShowAddWatchListRequest.tvShowRemoveWatchList(
                accountID: accountID,
                mediaWatchListRequestEntity: requestEntity
            ),
            type: MediaWatchListResponseEntity.self
        )
    }
    
    func getWatchlistTVShows(accountID: Int,page:Int) async throws -> [TVShowItem] {
        return try await tmdbManager.initRequest(
            with: TVShowAddWatchListRequest.getWatchListTVShows(accountID: accountID,page: page),
            type: TVShowResponse.self
        ).results
    }
    
    func getWatchlistTVShowsTotalCount(accountID: Int) async throws -> Int {
        return try await tmdbManager.initRequest(
            with: TVShowAddWatchListRequest.getWatchListTVShows(accountID: accountID,page: 1),
            type: TVShowResponse.self
        ).totalResults
    }
    
}
