//
//  SearchPersonRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 29/07/2025.
//

import Foundation


enum SearchPersonRequest: APIRequest {
    
    case searchPerson(query: String,page:Int)
    
    var host: String {
        APIConstants.host
    }
    
    var path: String {
        switch self {
        case .searchPerson:
           return "/3/search/person"
        }
    }
    
    var urlParams: [String : String?] {
        var params: [String : String?] = [:]
        switch self {
        case .searchPerson(let query,let page):
            params["query"] = query
            params["page"] = "\(page)"
        }
        return params
    }
    
    var requestType: RequestType {
        .GET
    }
}
