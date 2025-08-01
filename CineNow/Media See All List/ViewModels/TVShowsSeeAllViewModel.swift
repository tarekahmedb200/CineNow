//
//  TVShowsSeeAllViewModel.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation


@MainActor
class TVShowsSeeAllViewModel: ObservableObject {
    
    @Published var tvShows: [TVShowItem] = []
    @Published var page: Int = 1
    
    private var tvShowListRepository : TVShowListRepository
    
    
    init() {
        tvShowListRepository = TVShowListRepository()
        
        Task {
            await getPopularTVShows()
        }
    }
    
    func loadMoreTVShows() async {
        page += 1
        await getPopularTVShows()
    }
    
    private func getPopularTVShows() async {
        do {
            let fetchedTvShows = try await tvShowListRepository.getPopularTVShows(page: page)
            tvShows.append(contentsOf: fetchedTvShows)
        } catch  {
            print(error)
        }
    }
    
}
