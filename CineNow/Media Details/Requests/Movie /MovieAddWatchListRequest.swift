//
//  MovieAddWatchListRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation


enum MovieAddWatchListRequest: APIRequest {
    
    case movieAddWatchList(accountID:Int,mediaWatchListRequestEntity: MediaWatchListRequestEntity)
    case movieRemoveWatchList(accountID:Int,mediaWatchListRequestEntity: MediaWatchListRequestEntity)
    case getWatchListMovies(accountID:Int,page:Int)
    
    var host: String {
        APIConstants.host
    }
    
    var path: String {
        switch self {
        case .movieAddWatchList(let accountID,_), .movieRemoveWatchList(let accountID,_):
            return "/3/account/\(accountID)/watchlist"
        case .getWatchListMovies(let accountID,_):
            return "/3/account/\(accountID)/watchlist/movies"
        }
    }
    
    var httpBody: (any Codable)? {
        switch self {
            
        case .movieAddWatchList(_, let mediaWatchListRequestEntity) ,.movieRemoveWatchList(_, let mediaWatchListRequestEntity) :
            return mediaWatchListRequestEntity
        case .getWatchListMovies:
            return nil
        }
    }
    
    var requestType: RequestType {
        switch self {
        case .movieAddWatchList, .movieRemoveWatchList:
            return .POST
        case .getWatchListMovies:
            return .GET
        }
    }
    
    var urlParams: [String : String?] {
        var params: [String : String?] = [:]
        switch self {
        case .getWatchListMovies(_,let page):
            params["page"] = "\(page)"
        default :
            break
        }
        return params
    }
    
    
    
}
