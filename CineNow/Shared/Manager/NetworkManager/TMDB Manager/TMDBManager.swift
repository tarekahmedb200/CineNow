//
//  TMDBManager.swift
//  CineNow
//
//  Created by tarek ahmed on 16/07/2025.
//

import Foundation

class TMDBManager {
    
    private var urlSession : URLSession
    
    init(urlSession: URLSession = .shared) {
        self.urlSession = urlSession
    }
}

extension TMDBManager {
    
    func initRequest<T>(with data: any APIRequest, type: T.Type) async throws -> T where T : Decodable {
        
        let urlRequest = try data.createUrlRequest()
        
        print("Request URL:", urlRequest.url ?? "nil")
        print("Request Headers:", urlRequest.allHTTPHeaderFields ?? [:])
        print("Request Method:", urlRequest.httpMethod ?? "nil")
        
        let (responseData, response) = try await urlSession.data(for: urlRequest)
        
        // printing data json representation in the form of logging messages
        print(responseData.prettyPrintedJSONString)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw TMDBError.invalidServerResponse
        }
        
        let decodedData = try JSONDecoder().decode(T.self, from: responseData)
        return decodedData
    }
}

import Foundation

extension Data {
    var prettyPrintedJSONString: String {
        guard
            let object = try? JSONSerialization.jsonObject(with: self, options: []),
            let data = try? JSONSerialization.data(withJSONObject: object, options: [.prettyPrinted]),
            let prettyString = String(data: data, encoding: .utf8)
        else {
            return String(decoding: self, as: UTF8.self) // Fallback if not valid JSON
        }

        return prettyString
    }
}

