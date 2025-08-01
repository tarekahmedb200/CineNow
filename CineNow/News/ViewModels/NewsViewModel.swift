//
//  NewsViewModel.swift
//  CineNow
//
//  Created by tarek ahmed on 30/07/2025.
//

import Foundation


@MainActor
class NewsViewModel: ObservableObject {
    
    @Published var articles = [Article]()
    
    private var newsRepository : NewsRepository
    
    init() {
        newsRepository = NewsRepository()
        
        Task {
            await getTopHeadlines()
        }
    }
        
    private func getTopHeadlines() async {
        do {
            articles = try await newsRepository.getNewTopHeadlines()
            print(articles)
        } catch  {
            print(error)
        }
    }
}
