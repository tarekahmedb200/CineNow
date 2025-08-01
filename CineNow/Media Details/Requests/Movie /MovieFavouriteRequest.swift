//
//  MovieAddFavouriteRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation


enum MovieFavouriteRequest: APIRequest {
    
    case movieAddFavourite(accountID:Int,mediaFavouriteRequestEntity: MediaFavouriteRequestEntity)
    case movieRemoveFavourite(accountID:Int,mediaFavouriteRequestEntity: MediaFavouriteRequestEntity)
    case getFavoriteMovies(accountID:Int,page:Int)
    
    var host: String {
        APIConstants.host
    }
    
    var path: String {
        switch self {
        case .movieAddFavourite(let accountID,_), .movieRemoveFavourite(let accountID,_):
            return "/3/account/\(accountID)/favorite"
        case .getFavoriteMovies(let accountID,_):
            return "/3/account/\(accountID)/favorite/movies"
        }
    }
    
    var httpBody: (any Codable)? {
        switch self {
            
        case .movieAddFavourite(_,mediaFavouriteRequestEntity: let mediaFavouriteRequestEntity) , .movieRemoveFavourite(_,mediaFavouriteRequestEntity: let mediaFavouriteRequestEntity):
            return mediaFavouriteRequestEntity
        case .getFavoriteMovies:
            return nil
        }
    }
    
    var requestType: RequestType {
        switch self {
        case .movieAddFavourite, .movieRemoveFavourite:
            return .POST
        case .getFavoriteMovies:
            return .GET
        }
    }
    
    
    var urlParams: [String : String?] {
        var params: [String : String?] = [:]
        switch self {
        case .getFavoriteMovies(_,let page):
            params["page"] = "\(page)"
        default :
            break
        }
        return params
    }
}

