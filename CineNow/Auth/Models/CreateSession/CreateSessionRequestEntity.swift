//
//  CreateSessionRequestEntity.swift
//  CineNow
//
//  Created by tarek ahmed on 21/07/2025.
//

import Foundation


struct CreateSessionRequestEntity: Codable {
    
    var requestToken: String
    
    enum CodingKeys: String ,CodingKey {
        case requestToken = "request_token"
    }
}
