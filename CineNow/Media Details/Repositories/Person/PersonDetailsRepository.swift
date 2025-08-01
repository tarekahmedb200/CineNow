//
//  PersonDetailsRepository.swift
//  CineNow
//
//  Created by tarek ahmed on 27/07/2025.
//

import Foundation

class PersonDetailsRepository {
    private var tmdbManager: TMDBManager
    
    init() {
        tmdbManager = TMDBManager()
    }
}

extension PersonDetailsRepository {
    
    func getPersonDetails(personID:Int) async throws -> PersonDetails {
        return try await tmdbManager.initRequest(with: PersonDetailsRequest.personDetails(personID: personID) ,type: PersonDetails.self)
    }
    
    func getPersonMovies(personID:Int) async throws -> [MovieItem] {
        return try await tmdbManager.initRequest(with: PersonDetailsRequest.personMovies(personID: personID) ,type: PersonMovieResponse.self).cast
    }
    
    func getPersonTVShows(personID:Int) async throws -> [TVShowItem] {
        return try await tmdbManager.initRequest(with: PersonDetailsRequest.personTVShows(personID: personID) ,type: PersonTVShowResponse.self).cast
    }
        
}


