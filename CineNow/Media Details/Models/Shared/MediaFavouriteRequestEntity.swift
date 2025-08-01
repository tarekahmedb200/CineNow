//
//  MediaFavouriteRequestEntity.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation


struct MediaFavouriteRequestEntity : Codable {
    
    var mediaType : String
    var mediaId : Int
    var favorite : Bool
    
    enum CodingKeys: String ,CodingKey {
        case mediaType = "media_type"
        case mediaId = "media_id"
        case favorite = "favorite"
    }
}
