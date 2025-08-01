//
//  SearchMovieRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 29/07/2025.
//

import Foundation


enum SearchMovieRequest: APIRequest {
    
    case searchMovie(query: String,page:Int)
    
    var host: String {
        APIConstants.host
    }
    
    var path: String {
        switch self {
        case .searchMovie:
           return "/3/search/movie"
        }
    }
    
    var urlParams: [String : String?] {
        var params: [String : String?] = [:]
        switch self {
        case .searchMovie(let query,let page):
            params["query"] = query
            params["page"] = "\(page)"
        }
        return params
    }
    
    var requestType: RequestType {
        .GET
    }
}
