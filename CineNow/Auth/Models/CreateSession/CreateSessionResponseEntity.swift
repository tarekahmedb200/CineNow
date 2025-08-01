//
//  CreateSessionResponseEntity.swift
//  CineNow
//
//  Created by tarek ahmed on 21/07/2025.
//

import Foundation

struct CreateSessionResponseEntity: Codable {
    var success: Bool
    var sessionID: String
    
    enum CodingKeys: String ,CodingKey {
        case sessionID = "session_id"
        case success
    }
}

