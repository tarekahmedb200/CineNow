//
//  SearchTVShowRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 29/07/2025.
//

import Foundation


enum SearchTVShowRequest: APIRequest {
    
    case searchTVShow(query: String,page:Int)
    
    var host: String {
        APIConstants.host
    }
    
    var path: String {
        switch self {
        case .searchTVShow:
           return "/3/search/tv"
        }
    }
    
    var urlParams: [String : String?] {
        var params: [String : String?] = [:]
        switch self {
        case .searchTVShow(let query,let page):
            params["query"] = query
            params["page"] = "\(page)"
        }
        return params
    }
    
    var requestType: RequestType {
        .GET
    }
}
