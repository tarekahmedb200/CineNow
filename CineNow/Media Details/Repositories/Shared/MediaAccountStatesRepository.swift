//
//  MediaAccountStatesRepository.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation


class MediaAccountStatesRepository {
    private var tmdbManager: TMDBManager
    
    init() {
        tmdbManager = TMDBManager()
    }
}

extension MediaAccountStatesRepository {
    
    // MARK: - Movie Account States
    func getMovieAccountStates(movieID: Int) async throws -> MovieAccountStateResponse {
        return try await tmdbManager.initRequest(
            with: MediaAccountStatesRequest.getMovieAccountStates(movieID: movieID),
            type: MovieAccountStateResponse.self
        )
    }
    
    // MARK: - TV Show Account States
    func getTVShowAccountStates(tvShowID: Int) async throws -> MovieAccountStateResponse {
        return try await tmdbManager.initRequest(
            with: MediaAccountStatesRequest.getTVShowAccountStates(tvShowID: tvShowID),
            type: MovieAccountStateResponse.self
        )
    }
}
