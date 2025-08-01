//
//  UserProfile.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import Foundation


struct UserProfile: Codable {
    let avatar: Avatar
    let id: Int
    let name: String
    let username: String
    
    enum CodingKeys: String, CodingKey {
        case avatar, id, name, username
    }
    
    func getPosterURL(with imageSize : ImageSizeUrls) -> URL? {
        let posterPath = avatar.tmdb.avatarPath
        let URLString = "\(APIConstants.imageHost)\(imageSize.rawValue)\(posterPath)"
        return URL(string: URLString)
    }
}

// MARK: - Avatar Model
struct Avatar: Codable {
    let tmdb: TMDB
}

// MARK: - TMDB Model
struct TMDB: Codable {
    let avatarPath: String
    
    enum CodingKeys: String, CodingKey {
        case avatarPath = "avatar_path"
    }
}


extension UserProfile {
    static let mockUsers: [UserProfile] = [
        UserProfile(
            avatar: Avatar(
                tmdb: TMDB(avatarPath: "/mGqB0gV3SRRy1P6aPJaJWMkL26o.jpg")
            ),
            id: 21406544,
            name: "Tarek Ahmed",
            username: "tarekahmedb200"
        ),
        UserProfile(
            avatar: Avatar(
                tmdb: TMDB(avatarPath: "/5qHNjhtjMD4YWH3UP0rm4tKwxCL.jpg")
            ),
            id: 12345,
            name: "Sarah Johnson",
            username: "sarah_movies"
        ),
        UserProfile(
            avatar: Avatar(
                tmdb: TMDB(avatarPath: "/xYY9q7t8kDUEo0cUwbZOHdPnLTB.jpg")
            ),
            id: 67890,
            name: "Mike Chen",
            username: "mikecinema"
        ),
        UserProfile(
            avatar: Avatar(
                tmdb: TMDB(avatarPath: "/8B7FZ9p4YGTLCvg5y3bI4wMQl5P.jpg")
            ),
            id: 11111,
            name: "Emma Wilson",
            username: "emmawatches"
        ),
        UserProfile(
            avatar: Avatar(
                tmdb: TMDB(avatarPath: "/4x3O5s5vQ8PmJ4qeUj3YTVQ9lPa.jpg")
            ),
            id: 22222,
            name: "Alex Rodriguez",
            username: "alexfilm"
        ),
        UserProfile(
            avatar: Avatar(
                tmdb: TMDB(avatarPath: "/7KqvP8eD7xvqK2PkZqQ1YbY8dMC.jpg")
            ),
            id: 33333,
            name: "Lisa Thompson",
            username: "lisaloves"
        ),
        UserProfile(
            avatar: Avatar(
                tmdb: TMDB(avatarPath: "/9pN6z8p1VLzOr6mQ4YRPHg2kJqB.jpg")
            ),
            id: 44444,
            name: "David Kim",
            username: "davidwatches"
        ),
        UserProfile(
            avatar: Avatar(
                tmdb: TMDB(avatarPath: "/2qQ8PQ5k7dKfQk9zNMZQqCr6dEF.jpg")
            ),
            id: 55555,
            name: "Rachel Green",
            username: "rachelfilm"
        ),
        UserProfile(
            avatar: Avatar(
                tmdb: TMDB(avatarPath: "/8pD9KvQ5rYQT3CjqFoS8kKwGqPz.jpg")
            ),
            id: 66666,
            name: "James Brown",
            username: "jamesbrown"
        ),
        UserProfile(
            avatar: Avatar(
                tmdb: TMDB(avatarPath: "/5nK8Jp4v3jVqKqQCqYj6YoZnBXz.jpg")
            ),
            id: 77777,
            name: "Olivia Martinez",
            username: "oliviaviews"
        )
    ]
    
}


