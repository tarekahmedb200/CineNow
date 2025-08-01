//
//  GetTokenRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 20/07/2025.
//

import Foundation

enum GetTokenRequest: APIRequest {
    
    case getToken
    
    var host: String {
        APIConstants.host
    }
    
    var path: String {
       switch self {
        case .getToken:
           return "/3/authentication/token/new"
       }
    }
    
    var requestType: RequestType {
        .GET
    }
}
