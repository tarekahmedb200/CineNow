//
//  CreateSessionRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 20/07/2025.
//

import Foundation


enum CreateSessionRequest: APIRequest {
    case createSession(CreateSessionRequestEntity)
    
    var host: String {
        APIConstants.host
    }
    
    var path: String {
        "/3/authentication/session/new"
    }
    
    var requestType: RequestType {
        .POST
    }
    
    var httpBody: (any Codable)? {
        switch self {
        case .createSession(let value):
            return value
        }
    }
    
}
