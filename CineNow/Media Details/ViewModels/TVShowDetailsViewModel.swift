//
//  TVShowDetailsViewModel.swift
//  CineNow
//
//  Created by tarek ahmed on 30/07/2025.
//

import Foundation

@MainActor
class TVShowDetailsViewModel: ObservableObject {
    
    @Published var tvShowDetails: TVShowDetails?
    @Published var tvReviews : [Review] = []
    @Published var tvVideos : [Video] = []
    @Published var tvImages : [MediaImage] = []
    @Published var castMembers : [CastMember] = []
    @Published var similarTVShows : [TVShowItem] = []
    
    @Published var isFavorite : Bool = false
    @Published var isWatchlist : Bool = false
    
    @Published var isloading : Bool = false
    @Published var showAlert : Bool = false
    @Published var errorMessage : String = "" {
        didSet {
            if !errorMessage.isEmpty {
                self.showAlert = true
            }
        }
    }
    
    private var tvShowDetailsRepository: TVShowDetailsRepository
    private var mediaAccountStatesRepository: MediaAccountStatesRepository
    private var tvShowFavouriteRepository: TVShowFavouriteRepository
    private var tvShowWatchListRepository: TVShowWatchListRepository
    private var userProfileRepository: UserProfileRepository
    
    
    private var tvShowID: Int
    private var accountID: Int = 0
    
    init(tvShowID: Int) {
        tvShowDetailsRepository = TVShowDetailsRepository()
        mediaAccountStatesRepository = MediaAccountStatesRepository()
        tvShowFavouriteRepository = TVShowFavouriteRepository()
        tvShowWatchListRepository = TVShowWatchListRepository()
        userProfileRepository = UserProfileRepository()
        
        self.tvShowID = tvShowID
        
        Task {
            
            await getUserProfile()
            
            await withTaskGroup(of: Void.self) { group in
                group.addTask { [weak self] in
                    await self?.getTVShowDetails()
                }
                
                group.addTask { [weak self] in
                    await self?.getTVShowPersons()
                }
                
                group.addTask { [weak self] in
                    await self?.getTVShowVideos()
                }
                
                group.addTask { [weak self] in
                    await self?.getTVShowImages()
                }
                
                group.addTask { [weak self] in
                    await self?.getTVShowReviews()
                }
                
                group.addTask { [weak self] in
                    await self?.getTVShowRecommendations()
                }
                
                group.addTask { [weak self] in
                    await self?.checkTVShowStatus()
                }
                
            }
            
        }
    }
    
    
    func getUserProfile() async {
        do {
            let userProfile = try await userProfileRepository.getUserProfile()
            accountID = userProfile.id
        } catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    func getTVShowDetails() async {
        do {
            tvShowDetails = try await tvShowDetailsRepository.getTVShowDetails(tvShowID: tvShowID)
            
        } catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    func getTVShowPersons() async {
        do {
            castMembers = try await tvShowDetailsRepository.getTVShowPersons(tvShowID: tvShowID)
        } catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    func getTVShowVideos() async {
        do {
            tvVideos = try await tvShowDetailsRepository.getTVShowVideos(tvShowID: tvShowID)
            
        } catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    func getTVShowImages() async {
        do {
            tvImages = try await tvShowDetailsRepository.getTVShowImages(tvShowID: tvShowID)
        } catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    func getTVShowReviews() async {
        do {
            tvReviews = try await tvShowDetailsRepository.getTVShowReviews(tvShowID: tvShowID)
        } catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    func getTVShowRecommendations() async {
        do {
            similarTVShows = try await tvShowDetailsRepository.getTVShowRecommendations(tvShowID: tvShowID)
        } catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    
    func checkTVShowStatus() async {
        do {
            let tvShowStatus = try await mediaAccountStatesRepository.getTVShowAccountStates(tvShowID: tvShowID)
            isFavorite = tvShowStatus.favorite
            isWatchlist = tvShowStatus.watchlist
        } catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    
    func toggleFavorite() async {
        
        let response: MediaFavouriteResponseEntity
        
        do {
            if isFavorite {
                response = try await tvShowFavouriteRepository.removeTVShowFromFavourites(accountID: accountID, tvShowID: tvShowID)
            }else {
                response = try await tvShowFavouriteRepository.addTVShowToFavourites(accountID: accountID, tvShowID: tvShowID)
            }
            
            if response.success == true  {
                isFavorite.toggle()
            }
        }catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    func toggleWatchlist() async {
        let response: MediaWatchListResponseEntity
        
        do {
            if isWatchlist {
                response = try await tvShowWatchListRepository.removeTVShowFromWatchlist(accountID: accountID, tvShowID: tvShowID)
            }else {
                response = try await tvShowWatchListRepository.addTVShowToWatchlist(accountID: accountID, tvShowID: tvShowID)
            }
            
            if response.success == true {
                isWatchlist.toggle()
            }
            
        }catch {
            errorMessage = error.localizedDescription
        }
    }
    
    
    
}
