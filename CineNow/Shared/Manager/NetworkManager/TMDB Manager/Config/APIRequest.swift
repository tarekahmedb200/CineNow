//
//  APIRequest.swift
//  CineNow
//
//  Created by tarek ahmed on 16/07/2025.
//

import Foundation

protocol APIRequest {
    var path: String { get }
    var host: String { get }
    var requestType: RequestType { get }
    var headers: [String: String] { get }
    var httpBody: Codable? { get }
    var urlParams: [String: String?] { get }
}

// MARK: - Default RequestProtocol
extension APIRequest {
   
    var httpBody: Codable? {
        return nil
    }
    
    var urlParams: [String: String?] {
        [:]
    }
    
    
    var headers: [String: String] {
        [
            "Content-Type": "application/json",
            "Authorization": "Bearer \(APIConstants.apiAccessToken)"
        ]
    }
    
    
    func createUrlRequest() throws -> URLRequest {
        
        guard let url = createURLComponents().url else {
            throw TMDBError.invalidURL
        }
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = requestType.rawValue
        
        if !headers.isEmpty {
            urlRequest.allHTTPHeaderFields = headers
        }
        
        if let httpBody = httpBody {
            urlRequest.httpBody = try JSONEncoder().encode(httpBody)
        }
        
        return urlRequest
    }
    
    private func createURLComponents() -> URLComponents {
        var components = URLComponents()
        components.scheme = "https"
        components.host = host
        components.path = path
        
        if !urlParams.isEmpty {
            components.queryItems = urlParams.map {
                URLQueryItem(name: $0, value: $1)
            }
        }
        
        return components
    }
    
}
