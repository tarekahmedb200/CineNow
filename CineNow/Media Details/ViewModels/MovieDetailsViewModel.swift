//
//  MovieDetailsViewModel.swift
//  CineNow
//
//  Created by tarek ahmed on 27/07/2025.
//

import Foundation

@MainActor
class MovieDetailsViewModel: ObservableObject {
    
    @Published var movieDetails: MovieDetails?
    @Published var movieReviews : [Review] = []
    @Published var movieVideos : [Video] = []
    @Published var movieImages : [MediaImage] = []
    @Published var castMembers : [CastMember] = []
    @Published var similarMovies : [MovieItem] = []
    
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
    
    private var movieDetailsRepository: MovieDetailsRepository
    private var mediaAccountStatesRepository: MediaAccountStatesRepository
    private var movieFavouriteRepository: MovieFavouriteRepository
    private var movieWatchListRepository: MovieWatchListRepository
    private var userProfileRepository: UserProfileRepository
    private var movieID: Int
    private var accountID: Int = 0
    
    init(movieID:Int) {
        movieDetailsRepository = MovieDetailsRepository()
        mediaAccountStatesRepository = MediaAccountStatesRepository()
        movieFavouriteRepository = MovieFavouriteRepository()
        movieWatchListRepository = MovieWatchListRepository()
        userProfileRepository = UserProfileRepository()
        
        self.movieID = movieID
        
        Task {
            
            await getUserProfile()
            
            await withTaskGroup(of: Void.self) { [weak self] group in
                
                guard let weakSelf = self else { return }
                
                group.addTask {
                    await weakSelf.getMovieDetails()
                }
                group.addTask {
                    await weakSelf.getMoviePersons()
                }
                group.addTask {
                    await weakSelf.getMovieVideos()
                }
                group.addTask {
                    await weakSelf.getMovieImages()
                }
                group.addTask {
                    await weakSelf.getMovieReviews()
                }
                group.addTask {
                    await weakSelf.getMovieRecommendations()
                }
                
                group.addTask {
                    await weakSelf.checkMovieStatus()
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
    
    func getMovieDetails() async {
        do {
            movieDetails = try await movieDetailsRepository.getMovieDetails(movieID: movieID)
        } catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    func getMoviePersons() async {
        do {
            castMembers = try await movieDetailsRepository.getMoviePersons(movieID: movieID)
        } catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    func getMovieVideos() async {
        do {
            movieVideos = try await movieDetailsRepository.getMovieVideos(movieID: movieID)
            print(movieVideos)
        } catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    func getMovieImages() async {
        do {
            movieImages = try await movieDetailsRepository.getMovieImages(movieID: movieID)
        } catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    func getMovieReviews() async {
        do {
            movieReviews = try await movieDetailsRepository.getMovieReviews(movieID: movieID)
        } catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    func getMovieRecommendations() async {
        do {
            similarMovies = try await movieDetailsRepository.getMovieRecommendations(movieID: movieID)
        } catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    
    func checkMovieStatus() async {
        do {
            let movieStatus = try await mediaAccountStatesRepository.getMovieAccountStates(movieID: movieID)
            isFavorite = movieStatus.favorite
            isWatchlist = movieStatus.watchlist
        } catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    func toggleFavorite() async {
        
        let response: MediaFavouriteResponseEntity
        
        do {
            if isFavorite {
                response = try await movieFavouriteRepository.removeMovieFromFavourites(accountID: accountID, movieID: movieID)
            }else {
                response = try await movieFavouriteRepository.addMovieToFavourites(accountID: accountID, movieID: movieID)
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
                response = try await movieWatchListRepository.removeMovieFromWatchlist(accountID: accountID, movieID: movieID)
            }else {
                response = try await movieWatchListRepository.addMovieToWatchlist(accountID: accountID, movieID: movieID)
            }
            
            if response.success == true {
                isWatchlist.toggle()
            }
            
        }catch {
            errorMessage = error.localizedDescription
        }
    }
    
    
}
