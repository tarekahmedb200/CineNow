//
//  MovieDetailsRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 27/07/2025.
//

import Foundation

enum MovieDetailsRequest: APIRequest {
    
    case movieDetails(movieID: Int)
    case movieVideos(movieID: Int)
    case movieImages(movieID: Int)
    case movieCredits(movieID: Int)
    case movieReviews(movieID: Int)
    case movieRecommendations(movieID: Int)
    
    var host: String {
        APIConstants.host
    }
    
    var path: String {
        switch self {
        case .movieDetails(let movieID):
            return "/3/movie/\(movieID)"
        case .movieCredits(let movieID):
            return "/3/movie/\(movieID)/credits"
        case .movieVideos(let movieID):
            return "/3/movie/\(movieID)/videos"
        case .movieReviews(let movieID):
            return "/3/movie/\(movieID)/reviews"
        case .movieImages(let movieID):
            return "/3/movie/\(movieID)/images"
        case .movieRecommendations(let movieID):
            return "/3/movie/\(movieID)/recommendations"
        }
    }
    
    var requestType: RequestType {
        .GET
    }
}

