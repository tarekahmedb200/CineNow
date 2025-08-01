//
//  TVShowAddWatchListRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation


enum TVShowAddWatchListRequest: APIRequest {
    
    case tvShowAddWatchList(accountID: Int, mediaWatchListRequestEntity: MediaWatchListRequestEntity)
    case tvShowRemoveWatchList(accountID: Int, mediaWatchListRequestEntity: MediaWatchListRequestEntity)
    case getWatchListTVShows(accountID: Int,page:Int)
    
    var host: String {
        APIConstants.host
    }
    
    var path: String {
        switch self {
        case .tvShowAddWatchList(let accountID, _), .tvShowRemoveWatchList(let accountID, _):
            return "/3/account/\(accountID)/watchlist"
        case .getWatchListTVShows(let accountID,_):
            return "/3/account/\(accountID)/watchlist/tv"
        }
    }
    
    var httpBody: (any Codable)? {
        switch self {
        case .tvShowAddWatchList(_, let mediaWatchListRequestEntity), .tvShowRemoveWatchList(_, let mediaWatchListRequestEntity):
            return mediaWatchListRequestEntity
        case .getWatchListTVShows:
            return nil
        }
    }
    
    var requestType: RequestType {
        switch self {
        case .tvShowAddWatchList, .tvShowRemoveWatchList:
            return .POST
        case .getWatchListTVShows:
            return .GET
        }
    }
    
    var urlParams: [String : String?] {
        var params: [String : String?] = [:]
        switch self {
        case .getWatchListTVShows(_,let page):
            params["page"] = "\(page)"
        default :
            break
        }
        return params
    }
}
