//
//  CreateSessionResponseEntity.swift
//  CineNow
//
//  Created by tarek ahmed on 21/07/2025.
//

import Foundation


struct CreateValidateLoginResponseEntity : Codable {
    var success : Bool
    var expiresAt : String
    var requestToken : String
    
    enum CodingKeys: String ,CodingKey {
        case success
        case expiresAt = "expires_at"
        case requestToken = "request_token"
    }
}
