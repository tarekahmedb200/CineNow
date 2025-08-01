//
//  WatchListViewModel.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation


@MainActor
class WatchListViewModel: ObservableObject {
    
    @Published var watchListMovies: [MovieItem] = []
    @Published var watchListTVShows: [TVShowItem] = []
    
    @Published var selectedMediaType : MediaType = .movie
    
    @Published var moviePage = 1
    @Published var tvShowPage = 1
    
    private var movieWatchListRepository: MovieWatchListRepository
    private var tvShowWatchListRepository: TVShowWatchListRepository
    private var userProfileRepository: UserProfileRepository
    
    private var accountID : Int = 0
    
    init() {
        movieWatchListRepository = MovieWatchListRepository()
        tvShowWatchListRepository = TVShowWatchListRepository()
        userProfileRepository = UserProfileRepository()
        
        
        Task {
            
            await getUserProfile()
            
            await withTaskGroup(of: Void.self) { [weak self] group in
                
                guard let weakSelf = self else { return }
                
                group.addTask {
                    await weakSelf.getWatchListMovies()
                }
                
                group.addTask {
                    await weakSelf.getWatchListTVShows()
                }
                
            }
        }
    }
    
    
    func loadMoreMovies() async {
        moviePage += 1
        await getWatchListMovies()
    }
    
    
    func loadMoreTVShows() async {
        tvShowPage += 1
        await getWatchListTVShows()
    }
    
    private func getUserProfile() async {
        do {
            let userProfile = try await userProfileRepository.getUserProfile()
            accountID = userProfile.id
        } catch  {
            print(error)
        }
    }
    
    
    private func getWatchListMovies() async {
        do {
            let fetchedWatchListMovies = try await movieWatchListRepository.getWatchlistMovies(accountID: accountID, page: moviePage)
            watchListMovies.append(contentsOf: fetchedWatchListMovies)
        } catch  {
            print(error)
        }
    }
    
    private func getWatchListTVShows() async {
        do {
            let  fetchedWatchListTVShows = try await tvShowWatchListRepository.getWatchlistTVShows(accountID: accountID, page: tvShowPage)
            watchListTVShows.append(contentsOf: fetchedWatchListTVShows)
        } catch  {
            print(error)
        }
    }
    
}
