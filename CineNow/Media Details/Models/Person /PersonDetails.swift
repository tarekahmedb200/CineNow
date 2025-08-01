//
//  PersonDetails.swift
//  CineNow
//
//  Created by tarek ahmed on 30/07/2025.
//

import Foundation

struct PersonDetails: Codable {
    let biography: String
    let birthday: String?
    let deathday: String?
    let id: Int
    let knownForDepartment: String
    let name: String
    let placeOfBirth: String?
    let profilePath: String?
    
    enum CodingKeys: String, CodingKey {
        case biography
        case birthday
        case deathday
        case id
        case knownForDepartment = "known_for_department"
        case name
        case placeOfBirth = "place_of_birth"
        case profilePath = "profile_path"
    }
    
    
    func getPosterURL(with imageSize : ImageSizeUrls) -> URL? {
        guard let avatarPath = profilePath else { return nil }
        let URLString = "\(APIConstants.imageHost)\(imageSize.rawValue)\(avatarPath)"
        return URL(string: URLString)
    }
}

extension PersonDetails {
    static let mockData: [PersonDetails] = [
        PersonDetails(
            biography: "An iconic American actor known for his roles in action films.",
            birthday: "1946-07-06",
            deathday: nil,
            id: 1,
            knownForDepartment: "Acting",
            name: "Sylvester Stallone",
            placeOfBirth: "New York City, New York, USA",
            profilePath: "/path_to_stallone.jpg"
        ),
        PersonDetails(
            biography: "A talented actress with a career spanning both film and television.",
            birthday: "1980-11-05",
            deathday: nil,
            id: 2,
            knownForDepartment: "Acting",
            name: "Eva Green",
            placeOfBirth: "Paris, France",
            profilePath: "/path_to_evagreen.jpg"
        ),
        PersonDetails(
            biography: "An influential director known for creating mind-bending films.",
            birthday: "1970-07-30",
            deathday: nil,
            id: 3,
            knownForDepartment: "Directing",
            name: "Christopher Nolan",
            placeOfBirth: "London, England, UK",
            profilePath: "/path_to_nolan.jpg"
        ),
        PersonDetails(
            biography: "A legendary singer and actor who defined a generation.",
            birthday: "1935-01-08",
            deathday: "1977-08-16",
            id: 4,
            knownForDepartment: "Sound",
            name: "Elvis Presley",
            placeOfBirth: "Tupelo, Mississippi, USA",
            profilePath: "/path_to_elvis.jpg"
        )
    ]
}

