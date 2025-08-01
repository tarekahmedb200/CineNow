//
//  PersonItem.swift
//  CineNow
//
//  Created by tarek ahmed on 29/07/2025.
//

import Foundation


struct PersonResponse: Codable {
    let page: Int
    let results: [PersonItem]
    
    enum CodingKeys: String, CodingKey {
        case page, results
    }
}

struct PersonItem: Identifiable, Codable , Hashable {
    let id : Int
    let name: String
    let originalName: String
    let profilePath: String?
    
    enum CodingKeys: String, CodingKey {
        case id,name
        case originalName = "original_name"
        case profilePath = "profile_path"
    }
    
    func getProfileURL(with imageSize: ImageSizeUrls) -> URL? {
        guard let profilePath = profilePath else { return nil }
        let URLString = "\(APIConstants.imageHost)\(imageSize.rawValue)\(profilePath)"
        return URL(string: URLString)
    }
    
    var firstTwoCharactersOfName: String {
        guard name.count > 2 else { return name }
        return String(name.prefix(2)).capitalized
    }
}

extension PersonItem {
    static var mockData: [PersonItem] {
        return [
            PersonItem(
                id: 1,
                name: "Robert Downey Jr.",
                originalName: "Robert John Downey Jr.",
                profilePath: "/5qHNjhtjMD4YWH3UP0rm4tKwxCL.jpg"
            ),
            PersonItem(
                id: 2,
                name: "Scarlett Johansson",
                originalName: "Scarlett Ingrid Johansson",
                profilePath: "/6NsMbJXRlDZuDzatN2akFdGuTvx.jpg"
            ),
            PersonItem(
                id: 3,
                name: "Chris Evans",
                originalName: "Christopher Robert Evans",
                profilePath: "/3bOGNsHlrswhyW79uvIHH1V43JI.jpg"
            ),
            PersonItem(
                id: 4,
                name: "Mark Ruffalo",
                originalName: "Mark Alan Ruffalo",
                profilePath: "/z3dvKqMNDQWk3QLxzumloQVR0pv.jpg"
            ),
            PersonItem(
                id: 5,
                name: "Chris Hemsworth",
                originalName: "Christopher Hemsworth",
                profilePath: "/lrhth7yK9p3vy6p7AabDUM1THKl.jpg"
            ),
            PersonItem(
                id: 6,
                name: "Jeremy Renner",
                originalName: "Jeremy Lee Renner",
                profilePath: "/yG8RFcUDrpMXNO1KYmLK1FdGgQo.jpg"
            ),
            PersonItem(
                id: 7,
                name: "Tom Holland",
                originalName: "Thomas Stanley Holland",
                profilePath: "/bqRrTv1o84zSsCR6eqrytaEIwxs.jpg"
            ),
            PersonItem(
                id: 8,
                name: "Zendaya",
                originalName: "Zendaya Maree Stoermer Coleman",
                profilePath: "/kjisbWu6l4kpjGoFCJqfC0K6MXa.jpg"
            ),
            PersonItem(
                id: 9,
                name: "Ryan Reynolds",
                originalName: "Ryan Rodney Reynolds",
                profilePath: "/2Orm6l3z3zukF1q0AgIOUqvwLeB.jpg"
            ),
            PersonItem(
                id: 10,
                name: "Emma Stone",
                originalName: "Emily Jean Stone",
                profilePath: "/wqEypkBlUr3V4V4suNRnlTks2aJ.jpg"
            ),
            PersonItem(
                id: 11,
                name: "Leonardo DiCaprio",
                originalName: "Leonardo Wilhelm DiCaprio",
                profilePath: "/wo2hJpn04vbtmh0B9utCFdsQhxM.jpg"
            ),
            PersonItem(
                id: 12,
                name: "Jennifer Lawrence",
                originalName: "Jennifer Shrader Lawrence",
                profilePath: "/k6l8BWX1yqfGt95enzEkHoPvON4.jpg"
            ),
            PersonItem(
                id: 13,
                name: "John Smith",
                originalName: "John Smith",
                profilePath: nil
            ),
            PersonItem(
                id: 14,
                name: "A",
                originalName: "A",
                profilePath: "/someProfilePath.jpg"
            ),
            PersonItem(
                id: 15,
                name: "Al",
                originalName: "Albert",
                profilePath: nil
            )
        ]
    }
}
