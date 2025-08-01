//
//  TVShowRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 30/07/2025.
//

import Foundation

enum TVShowListRequest: APIRequest {
    
    case trendingTVShows(page: Int)
    case popularTVShows(page: Int)
    
    var host: String {
        APIConstants.host
    }
    
    var path: String {
        switch self {
        case .trendingTVShows:
            return "/3/trending/tv/day"
        case .popularTVShows:
            return "/3/tv/popular"
        }
    }
    
    var requestType: RequestType {
        .GET
    }
    
    var urlParams: [String : String?] {
        var params: [String: String?] = [:]
        switch self {
        case .trendingTVShows(page: let page), .popularTVShows(page: let page):
            params["page"] = "\(page)"
        }
        return params
    }
    
}
