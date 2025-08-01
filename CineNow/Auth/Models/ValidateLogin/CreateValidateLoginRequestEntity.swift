//
//  CreateSessionRequestEntity.swift
//  CineNow
//
//  Created by tarek ahmed on 20/07/2025.
//

import Foundation


struct CreateValidateLoginRequestEntity: Codable {
    var userName: String
    var password: String
    var requestToken: String
    
    enum CodingKeys: String ,CodingKey {
        case userName = "username"
        case password = "password"
        case requestToken = "request_token"
    }
}
