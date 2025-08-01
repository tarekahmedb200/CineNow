//
//  MovieListRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 22/07/2025.
//

import Foundation


enum MovieListRequest: APIRequest {
    
    case upcomingMovies(page: Int)
    case trendingMovies(page: Int)
    case popularMovies(page: Int)
    
    var host: String {
        APIConstants.host
    }
    
    var path: String {
         switch self {
         case .upcomingMovies:
            return "/3/movie/upcoming"
        case .trendingMovies:
            return "/3/trending/movie/day"
         case .popularMovies:
             return "/3/movie/popular"
         }
    }
    
    var requestType: RequestType {
        .GET
    }
    
    var urlParams: [String : String?] {
        var params: [String: String?] = [:]
        switch self {
        case .upcomingMovies(page: let page), .popularMovies(page: let page), .trendingMovies(page: let page):
            params["page"] = "\(page)"
        }
        return params
    }
    
}
