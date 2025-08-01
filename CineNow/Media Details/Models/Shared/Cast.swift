//
//  MovieCast.swift
//  CineNow
//
//  Created by tarek ahmed on 27/07/2025.
//

import Foundation

struct CastResponse: Codable {
    let id: Int
    let cast: [CastMember]
}

struct CastMember: Codable , Identifiable , Hashable {
    let adult: Bool
    let gender: Int?
    let id: Int
    let knownForDepartment: String
    let name: String
    let originalName: String
    let popularity: Double
    let profilePath: String?
    let castID: Int
    let character: String
    let creditID: String
    let order: Int
    
    
    func getPosterURL(with imageSize : ImageSizeUrls) -> URL? {
        guard let profilePath = profilePath else { return nil }
        let URLString = "\(APIConstants.imageHost)\(imageSize.rawValue)\(profilePath)"
        return URL(string: URLString)
    }
    
    enum CodingKeys: String, CodingKey {
        case adult, gender, id, name, popularity, character, order
        case knownForDepartment = "known_for_department"
        case originalName = "original_name"
        case profilePath = "profile_path"
        case castID = "cast_id"
        case creditID = "credit_id"
    }
}

// MARK: - Mock Data Extension
extension CastMember {
    static let mockCastMembers: [CastMember] = [
        CastMember(
            adult: false,
            gender: 2,
            id: 1001,
            knownForDepartment: "Acting",
            name: "Robert Downey Jr.",
            originalName: "Robert Downey Jr.",
            popularity: 98.5,
            profilePath: "/mock_profile_1.jpg",
            castID: 1,
            character: "Tony Stark / Iron Man",
            creditID: "credit_001",
            order: 0
        ),
        CastMember(
            adult: false,
            gender: 1,
            id: 1002,
            knownForDepartment: "Acting",
            name: "Scarlett Johansson",
            originalName: "Scarlett Johansson",
            popularity: 95.2,
            profilePath: "/mock_profile_2.jpg",
            castID: 2,
            character: "Natasha Romanoff / Black Widow",
            creditID: "credit_002",
            order: 1
        ),
        CastMember(
            adult: false,
            gender: 2,
            id: 1003,
            knownForDepartment: "Acting",
            name: "Chris Evans",
            originalName: "Christopher Robert Evans",
            popularity: 89.7,
            profilePath: "/mock_profile_3.jpg",
            castID: 3,
            character: "Steve Rogers / Captain America",
            creditID: "credit_003",
            order: 2
        ),
        CastMember(
            adult: false,
            gender: 1,
            id: 1004,
            knownForDepartment: "Acting",
            name: "Emma Stone",
            originalName: "Emily Jean Stone",
            popularity: 87.3,
            profilePath: nil,
            castID: 4,
            character: "Gwen Stacy",
            creditID: "credit_004",
            order: 3
        ),
        CastMember(
            adult: false,
            gender: 2,
            id: 1005,
            knownForDepartment: "Acting",
            name: "Tom Holland",
            originalName: "Thomas Stanley Holland",
            popularity: 85.9,
            profilePath: "/mock_profile_5.jpg",
            castID: 5,
            character: "Peter Parker / Spider-Man",
            creditID: "credit_005",
            order: 4
        ),
        CastMember(
            adult: false,
            gender: 1,
            id: 1006,
            knownForDepartment: "Acting",
            name: "Zendaya",
            originalName: "Zendaya Maree Stoermer Coleman",
            popularity: 92.1,
            profilePath: "/mock_profile_6.jpg",
            castID: 6,
            character: "MJ",
            creditID: "credit_006",
            order: 5
        ),
        CastMember(
            adult: false,
            gender: 2,
            id: 1007,
            knownForDepartment: "Acting",
            name: "Benedict Cumberbatch",
            originalName: "Benedict Timothy Carlton Cumberbatch",
            popularity: 78.4,
            profilePath: "/mock_profile_7.jpg",
            castID: 7,
            character: "Dr. Stephen Strange / Doctor Strange",
            creditID: "credit_007",
            order: 6
        ),
        CastMember(
            adult: false,
            gender: 0,
            id: 1008,
            knownForDepartment: "Acting",
            name: "Alex Johnson",
            originalName: "Alex Johnson",
            popularity: 45.6,
            profilePath: nil,
            castID: 8,
            character: "Supporting Character",
            creditID: "credit_008",
            order: 7
        )
    ]
}
