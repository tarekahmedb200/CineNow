//
//  GetTokenResponse.swift
//  CineNow
//
//  Created by tarek ahmed on 20/07/2025.
//

import Foundation


struct GetTokenResponseEntity: Decodable {
    var success : Bool
    var expiresAt : String
    var requestToken : String
    
    enum CodingKeys: String ,CodingKey {
        case success
        case expiresAt = "expires_at"
        case requestToken = "request_token"
    }
}
