//
//  DeleteSessionRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 01/08/2025.
//

import Foundation


enum DeleteSessionRequest: APIRequest {
    
    case deleteSession(DeleteSessionRequestEntity)
    
    var host: String {
        APIConstants.host
    }
    
    var path: String {
         switch self {
         case .deleteSession:
            return "/3/authentication/session"
         }
    }
    
    var requestType: RequestType {
        .DELETE
    }
    
    var httpBody: (any Codable)? {
        switch self {
        case .deleteSession(let value):
            return value
        }
    }
    
}
