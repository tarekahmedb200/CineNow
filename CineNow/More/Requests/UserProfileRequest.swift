//
//  UserProfileRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation


enum UserProfileRequest: APIRequest {
    
    case getUserProfile
    
    var host: String {
        APIConstants.host
    }
    
    var path: String {
         switch self {
         case .getUserProfile:
            return "/3/account"
         }
    }
    
    var requestType: RequestType {
        .GET
    }
    
}
