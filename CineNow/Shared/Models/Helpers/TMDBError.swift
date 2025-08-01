//
//  TMDBError.swift
//  CineNow
//
//  Created by tarek ahmed on 16/07/2025.
//

import Foundation


enum TMDBError: LocalizedError {
    
    case invalidServerResponse
    case invalidURL
    case unknown
    
    public var errorDescription: String? {
        switch self {
        case .invalidServerResponse:
            return "The server returned an invalid response."
        case .invalidURL:
            return "URL string is malformed."
        case .unknown :
            return "UnKnown error..."
        }
    }
    
}
