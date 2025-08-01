//
//  NewsRepository.swift
//  CineNow
//
//  Created by tarek ahmed on 30/07/2025.
//

import Foundation

class NewsRepository {
    let tmdbManager : TMDBManager
    
    init() {
        self.tmdbManager = TMDBManager()
    }
}

extension NewsRepository {
    
    func getNewTopHeadlines() async throws -> [Article] {
        let newsResponse = try await tmdbManager.initRequest(with: NewsRequest.getTopHeadlines,type: NewsResponse.self)
        return newsResponse.articles
    }
    
}

