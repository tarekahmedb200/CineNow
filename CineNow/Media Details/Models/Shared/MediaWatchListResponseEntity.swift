//
//  MediaWatchListResponseEntity.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation

struct MediaWatchListResponseEntity: Codable {
    var success: Bool
   
    enum CodingKeys: String ,CodingKey {
        case success = "success"
    }
}
