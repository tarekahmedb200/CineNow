//
//  MediaWatchListRequestEntity.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation


struct MediaWatchListRequestEntity : Codable {
    
    var mediaType: String
    var mediaId: Int
    var watchlist: Bool
    
    enum CodingKeys: String ,CodingKey {
        case mediaType = "media_type"
        case mediaId = "media_id"
        case watchlist = "watchlist"
    }
}
