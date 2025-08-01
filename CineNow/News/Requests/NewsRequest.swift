//
//  NewsRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 30/07/2025.
//

import Foundation

enum NewsRequest: APIRequest {
    
    case getTopHeadlines
    
    var host: String {
        NewsAPIConstants.host
    }
    
    var path: String {
        switch self {
        case .getTopHeadlines:
            return "/v2/top-headlines"
        }
    }
    
    var headers: [String : String] {
        [:]
    }
    
    var requestType: RequestType {
        .GET
    }
    
    var urlParams: [String : String?] {
        var params: [String: String?] = [:]
        switch self {
        case .getTopHeadlines:
            params["apiKey"] = "\(NewsAPIConstants.apiKey)"
            params["category"] = "entertainment"
        }
        return params
    }
    
}
