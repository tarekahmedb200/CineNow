//
//  TVShowAddFavouriteRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation


enum TVShowFavouriteRequest: APIRequest {
    
    case tvShowAddFavourite(accountID: Int, mediaFavouriteRequestEntity: MediaFavouriteRequestEntity)
    case tvShowRemoveFavourite(accountID: Int, mediaFavouriteRequestEntity: MediaFavouriteRequestEntity)
    case getFavoriteTVShows(accountID: Int,page:Int)
    
    var host: String {
        APIConstants.host
    }
    
    var path: String {
        switch self {
        case .tvShowAddFavourite(let accountID, _), .tvShowRemoveFavourite(let accountID, _):
            return "/3/account/\(accountID)/favorite"
        case .getFavoriteTVShows(let accountID,_):
            return "/3/account/\(accountID)/favorite/tv"
        }
    }
    
    var httpBody: (any Codable)? {
        switch self {
        case .tvShowAddFavourite(_, mediaFavouriteRequestEntity: let mediaFavouriteRequestEntity),
             .tvShowRemoveFavourite(_, mediaFavouriteRequestEntity: let mediaFavouriteRequestEntity):
            return mediaFavouriteRequestEntity
        case .getFavoriteTVShows(accountID: _):
            return nil
        }
    }
    
    var requestType: RequestType {
        switch self {
        case .tvShowAddFavourite, .tvShowRemoveFavourite:
            return .POST
        case .getFavoriteTVShows:
            return .GET
        }
    }
    
    var urlParams: [String : String?] {
        var params: [String : String?] = [:]
        switch self {
        case .getFavoriteTVShows(_,let page):
            params["page"] = "\(page)"
        default :
            break
        }
        return params
    }
}
