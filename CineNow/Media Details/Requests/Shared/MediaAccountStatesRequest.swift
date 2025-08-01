//
//  MediaAccountStatesRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation

enum MediaAccountStatesRequest: APIRequest {
    
    case getMovieAccountStates(movieID: Int)
    case getTVShowAccountStates(tvShowID: Int)
    
    var host: String {
        APIConstants.host
    }
    
    var path: String {
        switch self {
        case .getMovieAccountStates(let movieID):
            return "/3/movie/\(movieID)/account_states"
        case .getTVShowAccountStates(let tvShowID):
            return "/3/tv/\(tvShowID)/account_states"
        }
    }
    
    var requestType: RequestType {
        return .GET
    }
}
