//
//  UserProfileRepository.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation

class UserProfileRepository {
    let tmdbManager : TMDBManager
    
    init() {
        self.tmdbManager = TMDBManager()
    }
}

extension UserProfileRepository {
    
    func getUserProfile() async throws -> UserProfile {
        return try await tmdbManager.initRequest(with: UserProfileRequest.getUserProfile ,type: UserProfile.self)
    }

}
