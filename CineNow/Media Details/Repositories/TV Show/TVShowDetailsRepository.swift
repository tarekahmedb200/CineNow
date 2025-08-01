//
//  TVShowDetailsRepository.swift
//  CineNow
//
//  Created by tarek ahmed on 27/07/2025.
//

import Foundation

class TVShowDetailsRepository {
    private var tmdbManager: TMDBManager
    
    init() {
        tmdbManager = TMDBManager()
    }
}

extension TVShowDetailsRepository {
    
    func getTVShowDetails(tvShowID:Int) async throws -> TVShowDetails {
        return try await tmdbManager.initRequest(with: TVShowDetailsRequest.TVShowDetails(tvShowID: tvShowID),type: TVShowDetails.self)
    }
    
    func getTVShowPersons(tvShowID:Int) async throws -> [CastMember] {
        return try await tmdbManager.initRequest(with: TVShowDetailsRequest.TVShowCredits(tvShowID: tvShowID),type: CastResponse.self).cast
    }
    
    func getTVShowVideos(tvShowID:Int) async throws -> [Video] {
        return try await tmdbManager.initRequest(with: TVShowDetailsRequest.TVShowVideos(tvShowID: tvShowID) ,type: VideosResponse.self).results
    }
    
    func getTVShowImages(tvShowID:Int) async throws -> [MediaImage] {
        return try await tmdbManager.initRequest(with: TVShowDetailsRequest.TVShowImages(tvShowID: tvShowID) ,type: ImagesResponse.self).posters
    }
    
    func getTVShowReviews(tvShowID:Int) async throws -> [Review] {
        return try await tmdbManager.initRequest(with: TVShowDetailsRequest.TVShowReviews(tvShowID: tvShowID) ,type: ReviewsResponse.self).results
    }
    
    func getTVShowRecommendations(tvShowID:Int) async throws -> [TVShowItem] {
        return try await tmdbManager.initRequest(with: TVShowDetailsRequest.TVShowRecommendations(tvShowID: tvShowID) ,type: TVShowResponse.self).results
    }
    
}
