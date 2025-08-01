//
//  MovieSeeAllViewModel.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation

@MainActor
class MovieSeeAllViewModel: ObservableObject {
    
    @Published var movies: [MovieItem] = []
    @Published var page: Int = 1
    
    private var movieListRepository : MovieListRepository
    
    
    init() {
        movieListRepository = MovieListRepository()
        
        Task {
            await getPopularMovies()
        }
    }
    
    func loadMoreMovies() async {
        page += 1
        await getPopularMovies()
    }
    
    private func getPopularMovies() async {
        do {
           let fetchedMovies = try await movieListRepository.getPopularMovies(page: page)
            movies.append(contentsOf: fetchedMovies)
            print("movies Count ---> \(movies.count)")
        } catch  {
            print(error)
        }
    }
    
}

