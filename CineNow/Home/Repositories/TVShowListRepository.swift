//
//  TVShowListRepository.swift
//  CineNow
//
//  Created by tarek ahmed on 30/07/2025.
//

import Foundation


class TVShowListRepository {
    private var tmdbManager: TMDBManager
    
    init() {
        tmdbManager = TMDBManager()
    }
}

extension TVShowListRepository {
    
    func getPopularTVShows(page:Int) async throws -> [TVShowItem] {
        let tvShowResponse = try await tmdbManager.initRequest(with: TVShowListRequest.popularTVShows(page: page),type: TVShowResponse.self)
        let tvShows = tvShowResponse.results
        return tvShows
    }
    
    func getTrendingTVShows(page:Int) async throws -> [TVShowItem] {
        let tvShowResponse = try await tmdbManager.initRequest(with: TVShowListRequest.trendingTVShows(page: page) ,type: TVShowResponse.self)
        let tvShows = tvShowResponse.results
        return tvShows
    }
}
