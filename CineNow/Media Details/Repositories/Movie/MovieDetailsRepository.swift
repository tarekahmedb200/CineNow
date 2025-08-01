//
//  MovieDetailsRepository.swift
//  CineNow
//
//  Created by tarek ahmed on 27/07/2025.
//

import Foundation


class MovieDetailsRepository {
    private var tmdbManager: TMDBManager
    
    init() {
        tmdbManager = TMDBManager()
    }
}

extension MovieDetailsRepository {
    
    func getMovieDetails(movieID:Int) async throws -> MovieDetails {
        return try await tmdbManager.initRequest(with: MovieDetailsRequest.movieDetails(movieID: movieID) ,type: MovieDetails.self)
    }
    
    func getMoviePersons(movieID:Int) async throws -> [CastMember] {
        return try await tmdbManager.initRequest(with: MovieDetailsRequest.movieCredits(movieID: movieID) ,type: CastResponse.self).cast
    }
    
    func getMovieVideos(movieID:Int) async throws -> [Video] {
        return try await tmdbManager.initRequest(with: MovieDetailsRequest.movieVideos(movieID: movieID) ,type: VideosResponse.self).results
    }
    
    func getMovieImages(movieID:Int) async throws -> [MediaImage] {
        return try await tmdbManager.initRequest(with: MovieDetailsRequest.movieImages(movieID: movieID) ,type: ImagesResponse.self).posters
    }
    
    func getMovieReviews(movieID:Int) async throws -> [Review] {
        return try await tmdbManager.initRequest(with: MovieDetailsRequest.movieReviews(movieID: movieID) ,type: ReviewsResponse.self).results
    }
    
    func getMovieRecommendations(movieID:Int) async throws -> [MovieItem] {
        return try await tmdbManager.initRequest(with: MovieDetailsRequest.movieRecommendations(movieID: movieID) ,type: MovieResponse.self).results
    }
    
}


