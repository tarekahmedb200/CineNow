//
//  HomeViewModel.swift
//  CineNow
//
//  Created by tarek ahmed on 22/07/2025.
//

import Foundation

@MainActor
class HomeViewModel: ObservableObject {
        
    

    @Published var upcomingMovies: [MovieItem] = []
    @Published var popularMovies: [MovieItem] = []
    @Published var popularTVShows: [TVShowItem] = []
    @Published var currentIndex = 0
    @Published var timer: Timer?
    
    @Published var showAlert : Bool = false
    @Published var isloading : Bool = false
    
    @Published var errorMessage : String = "" {
        didSet {
            if !errorMessage.isEmpty {
                self.showAlert = true
            }
        }
    }
    
    private var movieListRepository: MovieListRepository
    private var tvShowListRepository: TVShowListRepository
    
    init() {
        movieListRepository = MovieListRepository()
        tvShowListRepository = TVShowListRepository()
        
        Task {
            await withTaskGroup(of: Void.self) { [weak self] group in
                
                guard let weakSelf = self else { return }
                
                group.addTask {
                    await weakSelf.getUpcomingMovies()
                }
                
                group.addTask {
                    await weakSelf.getPopularTVShows()
                }
                
                group.addTask {
                    await weakSelf.getPopularMovies()
                }
            }
        }
    }
    
    func getUpcomingMovies() async {
        do {
           
            // always get the first page only donot need that many movies
            upcomingMovies = Array(try await movieListRepository.getUpcomingMovies(page: 1).prefix(8))
            print(upcomingMovies)
        } catch  {
            errorMessage = error.localizedDescription
           
        }
    }
    
    func getPopularMovies() async {
        do {
            isloading = true
            // always get the first page only donot need that many movies
            popularMovies = Array(try await movieListRepository.getPopularMovies(page: 1).prefix(8))
            
            isloading = false
        } catch  {
            errorMessage = error.localizedDescription
            isloading = false
        }
    }
    
    func getPopularTVShows() async {
        do {
            // always get the first page only donot need that many movies
            popularTVShows = Array(try await tvShowListRepository.getPopularTVShows(page: 1).prefix(8))
        } catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    func startAutoTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 7.0, repeats: true) { [weak self] _ in
            guard let weakSelf = self else { return }
            
            Task {
                await MainActor.run {
                    weakSelf.currentIndex = (weakSelf.currentIndex + 1) % weakSelf.upcomingMovies.count
                }
            }
            
        }
    }
    
    func stopAutoTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    func swipeRight() {
        currentIndex = currentIndex > 0 ? currentIndex - 1 : upcomingMovies.count - 1
    }
    
    func swipeLeft() {
        currentIndex = (currentIndex + 1) % upcomingMovies.count
    }
    
}
