//
//  PersonDetailsRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 27/07/2025.
//

import Foundation


import Foundation

enum PersonDetailsRequest: APIRequest {
    
    case personDetails(personID: Int)
    case personTVShows(personID: Int)
    case personMovies(personID: Int)
    
    var host: String {
        APIConstants.host
    }
    
    var path: String {
        switch self {
        case .personDetails(let personID):
            return "/3/person/\(personID)"
        case .personMovies(let personID):
            return "/3/person/\(personID)/movie_credits"
        case .personTVShows(let personID):
            return "/3/person/\(personID)/tv_credits"
        }
    }
    
    var requestType: RequestType {
        .GET
    }
}
