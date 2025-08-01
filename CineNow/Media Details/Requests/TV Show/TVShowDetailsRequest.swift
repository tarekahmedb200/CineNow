//
//  TVShowDetailsRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 27/07/2025.
//

import Foundation



import Foundation


enum TVShowDetailsRequest: APIRequest {
    
    case TVShowDetails(tvShowID: Int)
    case TVShowVideos(tvShowID: Int)
    case TVShowImages(tvShowID: Int)
    case TVShowCredits(tvShowID: Int)
    case TVShowReviews(tvShowID: Int)
    case TVShowRecommendations(tvShowID: Int)
    
    var host: String {
        APIConstants.host
    }
    
    var path: String {
        switch self {
        case .TVShowDetails(let tvShowID):
            return "/3/tv/\(tvShowID)"
        case .TVShowVideos(let tvShowID):
            return "/3/tv/\(tvShowID)/credits"
        case .TVShowImages(let tvShowID):
            return "/3/tv/\(tvShowID)/videos"
        case .TVShowCredits(let tvShowID):
            return "/3/tv/\(tvShowID)/reviews"
        case .TVShowReviews(let tvShowID):
            return "/3/tv/\(tvShowID)/images"
        case .TVShowRecommendations(let tvShowID):
            return "/3/tv/\(tvShowID)/recommendations"
        }
    }
    
    var requestType: RequestType {
        .GET
    }
}
