//
//  CreateSessionRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 20/07/2025.
//

import Foundation


enum CreateValidateLoginRequest: APIRequest {
    case createSession(CreateValidateLoginRequestEntity)
    
    var host: String {
        APIConstants.host
    }
    
    var path: String {
        "/3/authentication/token/validate_with_login"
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
