//
//  MovieReview.swift
//  CineNow
//
//  Created by tarek ahmed on 27/07/2025.
//

import Foundation

struct ReviewsResponse: Codable {
    let id: Int
    let page: Int
    let results: [Review]
    let totalPages: Int
    let totalResults: Int
    
    enum CodingKeys: String, CodingKey {
        case id, page, results
        case totalPages = "total_pages"
        case totalResults = "total_results"
    }
}

struct Review: Codable , Identifiable {
    let author: String
    let authorDetails: AuthorDetails
    let content: String
    let createdAt: String
    let id: String
    let updatedAt: String
    let url: URL
    
    var createAtModifedDate: Date? {
        return createdAt.toLocalDate()
    }
    
    enum CodingKeys: String, CodingKey {
        case author, content, id, url
        case authorDetails = "author_details"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

struct AuthorDetails: Codable {
    let username: String
    let name: String?
    let avatarPath: String?
    let rating: Double?
    
    func getPosterURL(with imageSize : ImageSizeUrls) -> URL? {
        guard let avatarPath = avatarPath else { return nil }
        let URLString = "\(APIConstants.imageHost)\(imageSize.rawValue)\(avatarPath)"
        return URL(string: URLString)
    }
    
    var firstTwoCharactersOfUsername: String {
        guard username.count > 2 else { return username }
        return String(username.prefix(2)).capitalized
    }
    
    enum CodingKeys: String, CodingKey {
        case username, name
        case avatarPath = "avatar_path"
        case rating
    }
}


extension AuthorDetails {
    static let mockAuthors: [AuthorDetails] = [
        AuthorDetails(
            username: "moviecritic123",
            name: "John Smith",
            avatarPath: "/mock_avatar_1.jpg",
            rating: 8.5
        ),
        AuthorDetails(
            username: "filmfan",
            name: "Sarah Johnson",
            avatarPath: "/mock_avatar_2.jpg",
            rating: 7.0
        ),
        AuthorDetails(
            username: "cinemaholic",
            name: nil,
            avatarPath: nil,
            rating: 9.0
        ),
        AuthorDetails(
            username: "reviewmaster",
            name: "Mike Davis",
            avatarPath: "/mock_avatar_3.jpg",
            rating: nil
        ),
        AuthorDetails(
            username: "aj",
            name: "Alex",
            avatarPath: nil,
            rating: 6.5
        )
    ]
}

extension Review {
    static let mockReviews: [Review] = [
        Review(
            author: "moviecritic123",
            authorDetails: AuthorDetails.mockAuthors[0],
            content: "This movie is absolutely phenomenal! The cinematography is breathtaking, and the performances are top-notch. Every scene is carefully crafted and the storyline keeps you engaged from start to finish. The director has truly outdone themselves with this masterpiece.",
            createdAt: "2024-01-1",
            id: "review_001",
            updatedAt: "2024-01-15",
            url: URL(string: "https://www.themoviedb.org/review/review_001")!
        ),
        Review(
            author: "filmfan",
            authorDetails: AuthorDetails.mockAuthors[1],
            content: "Good movie overall, but it had some pacing issues in the middle act. The special effects were impressive and the cast did a solid job. Worth watching but not quite the masterpiece some claim it to be.",
            createdAt: "2024-01-12T14:20:00.000Z",
            id: "review_002",
            updatedAt: "2024-01-12T14:25:00.000Z",
            url: URL(string: "https://www.themoviedb.org/review/review_002")!
        ),
        Review(
            author: "cinemaholic",
            authorDetails: AuthorDetails.mockAuthors[2],
            content: "A true work of art! This film transcends typical genre boundaries and delivers something truly special. The emotional depth, combined with stellar technical execution, makes this a must-watch. One of the best films of the year without a doubt.",
            createdAt: "2024-01-10T09:15:00.000Z",
            id: "review_003",
            updatedAt: "2024-01-10T09:20:00.000Z",
            url: URL(string: "https://www.themoviedb.org/review/review_003")!
        ),
        Review(
            author: "reviewmaster",
            authorDetails: AuthorDetails.mockAuthors[3],
            content: "The movie tries to do too much and ends up feeling scattered. While there are some genuinely great moments, the overall execution feels rushed. The ending was particularly disappointing after such a strong setup.",
            createdAt: "2024-01-08T16:45:00.000Z",
            id: "review_004",
            updatedAt: "2024-01-08T16:50:00.000Z",
            url: URL(string: "https://www.themoviedb.org/review/review_004")!
        ),
        Review(
            author: "aj",
            authorDetails: AuthorDetails.mockAuthors[4],
            content: "Meh. It's okay.",
            createdAt: "2024-01-05T20:10:00.000Z",
            id: "review_005",
            updatedAt: "2024-01-05T20:12:00.000Z",
            url: URL(string: "https://www.themoviedb.org/review/review_005")!
        )
    ]
}
