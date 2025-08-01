//
//  UserProfileViewModel.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation
import Combine


@MainActor
class MoreViewModel: ObservableObject {
    
    @Published var userProfile: UserProfile?
    
    @Published var favoriteMoviesCount : Int = 0
    @Published var watchListMoviesCount : Int = 0
    @Published var favoriteTVShowsCount : Int = 0
    @Published var watchListTVShowsCount : Int = 0
    
    private var userProfileRepository : UserProfileRepository
    private var authRepository : AuthRepository
    private var movieFavouriteRepository : MovieFavouriteRepository
    private var movieWatchListRepository : MovieWatchListRepository
    private var tvShowFavouriteRepository : TVShowFavouriteRepository
    private var tvShowWatchListRepository : TVShowWatchListRepository
    
    private var cancellables: Set<AnyCancellable> = []
    
    init() {
        userProfileRepository = UserProfileRepository()
        authRepository = AuthRepository()
        movieFavouriteRepository = MovieFavouriteRepository()
        movieWatchListRepository = MovieWatchListRepository()
        tvShowFavouriteRepository = TVShowFavouriteRepository()
        tvShowWatchListRepository = TVShowWatchListRepository()
        
        Task {
            await self.getUserProfile()
            
            await withTaskGroup(of: Void.self) { [weak self] group in
                
                guard let weakSelf = self else { return }
                
                group.addTask {
                    await weakSelf.getFavoriteMoviesCount()
                }
                
                group.addTask {
                    await weakSelf.getWatchListMoviesCount()
                }
                
                group.addTask {
                    await weakSelf.getFavoriteTVShowsCount()
                }
                
                group.addTask {
                    await weakSelf.getWatchListTVShowsCount()
                }
            }
            
        }
    }
    
    
    func signOut() async -> Bool {
        do {
            return try await authRepository.signOut()
        } catch  {
            print(error)
            return false
        }
    }
    
    private func getUserProfile() async {
        do {
            userProfile = try await userProfileRepository.getUserProfile()
        } catch  {
            print(error)
        }
    }
    
    private func getFavoriteMoviesCount() async {
        guard let accountID = userProfile?.id else { return }
        do {
            let totalCount = try await movieFavouriteRepository.getFavoriteMoviesTotalCount(accountID: accountID)
            animateCount(to: totalCount, keyPath: \.favoriteMoviesCount)
        } catch {
            print(error)
        }
    }
    
    private func getWatchListMoviesCount() async {
        guard let accountID = userProfile?.id else { return }
        do {
            let totalCount = try await movieWatchListRepository.getWatchlistMovieTotalCount(accountID: accountID)
            animateCount(to: totalCount, keyPath: \.watchListMoviesCount)
        } catch {
            print(error)
        }
    }
    
    private func getFavoriteTVShowsCount() async {
        guard let accountID = userProfile?.id else { return }
        do {
            let totalCount = try await tvShowFavouriteRepository.getFavoriteTVShowsTotalCount(accountID: accountID)
            animateCount(to: totalCount, keyPath: \.favoriteTVShowsCount)
        } catch {
            print(error)
        }
    }
    
    private func getWatchListTVShowsCount() async {
        guard let accountID = userProfile?.id else { return }
        do {
            let totalCount = try await tvShowWatchListRepository.getWatchlistTVShowsTotalCount(accountID: accountID)
            animateCount(to: totalCount, keyPath: \.watchListTVShowsCount)
        } catch {
            print(error)
        }
    }
    
    func animateCount(to finalValue: Int, keyPath: ReferenceWritableKeyPath<MoreViewModel, Int>) {
        var cancellable: AnyCancellable?
        
        self[keyPath: keyPath] = 0
        
        cancellable =  Timer
            .publish(every: 0.02, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self = self else { return }
                if self[keyPath: keyPath] < finalValue {
                    self[keyPath: keyPath] += 1
                } else {
                    cancellable?.cancel()
                }
            }
        
        if let cancellable = cancellable {
            cancellables.insert(cancellable)
        }
        
    }
    
    
}
