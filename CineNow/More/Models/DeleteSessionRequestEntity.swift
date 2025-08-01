//
//  DeleteSessionRequestEntity.swift
//  CineNow
//
//  Created by tarek ahmed on 01/08/2025.
//

import Foundation


struct DeleteSessionRequestEntity: Codable {
    var sessionId: String
    
    enum CodingKeys: String,CodingKey {
        case sessionId = "session_id"
    }
}
