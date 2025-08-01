//
//  FavouriteViewModel.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation

@MainActor
class FavouriteViewModel: ObservableObject {
    
    @Published var favouriteMovies: [MovieItem] = []
    @Published var favouriteTVShows: [TVShowItem] = []
    
    @Published var selectedMediaType : MediaType = .movie
    
    @Published var moviePage = 1
    @Published var tvShowPage = 1
    
    private var movieFavouriteRepository: MovieFavouriteRepository
    private var tvShowFavouriteRepository: TVShowFavouriteRepository
    private var userProfileRepository: UserProfileRepository
    
    private var accountID : Int = 0
    
    init() {
        movieFavouriteRepository = MovieFavouriteRepository()
        tvShowFavouriteRepository = TVShowFavouriteRepository()
        userProfileRepository = UserProfileRepository()
        
        
        Task {
            
            await getUserProfile()
            
            await withTaskGroup(of: Void.self) { [weak self] group in
                
                guard let weakSelf = self else { return }
                
                group.addTask {
                    await weakSelf.getFavouriteMovies()
                }
                
                group.addTask {
                    await weakSelf.getFavouriteTVShows()
                }
                
            }
        }
    }
    
    
    func loadMoreMovies() async {
        moviePage += 1
        await getFavouriteMovies()
    }
    
    
    func loadMoreTVShows() async {
        tvShowPage += 1
        await getFavouriteTVShows()
    }
    
    private func getUserProfile() async {
        do {
            let userProfile = try await userProfileRepository.getUserProfile()
            accountID = userProfile.id
        } catch  {
            print(error)
        }
    }
    
    
    private func getFavouriteMovies() async {
        do {
           let fetchedFavouriteMovies = try await movieFavouriteRepository.getFavoriteMovies(accountID: accountID, page: moviePage)
           favouriteMovies.append(contentsOf: fetchedFavouriteMovies)
        } catch  {
            print(error)
        }
    }
    
    private func getFavouriteTVShows() async {
        do {
            let fetchedFavouriteTVShows = try await tvShowFavouriteRepository.getFavoriteTVShows(accountID: accountID, page: tvShowPage)
            favouriteTVShows.append(contentsOf: fetchedFavouriteTVShows)
        } catch  {
            print(error)
        }
    }
    
}
