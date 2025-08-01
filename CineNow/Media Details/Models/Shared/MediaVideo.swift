//
//  MovieVideo.swift
//  CineNow
//
//  Created by tarek ahmed on 27/07/2025.
//

import Foundation

struct VideosResponse: Codable {
    let id: Int
    let results: [Video]
}

struct Video: Codable ,Identifiable {
    let iso639_1: String
    let iso3166_1: String
    let name: String
    let key: String
    let publishedAt: String
    let site: String
    let size: Int
    let type: String
    let official: Bool
    let id: String
    
    enum CodingKeys: String, CodingKey {
        case iso639_1 = "iso_639_1"
        case iso3166_1 = "iso_3166_1"
        case name, key, site, size, type, official, id
        case publishedAt = "published_at"
    }
    
    var youTubeThumbnailURL: URL? {
        return URL(string: "https://img.youtube.com/vi/\(key)/maxresdefault.jpg")
    }
}


extension Video {
    static let mockVideos: [Video] = [
        Video(
            iso639_1: "en",
            iso3166_1: "US",
            name: "Fight Club – Theatrical Trailer (Remastered HD)",
            key: "6JnN1DmbqoU",
            publishedAt: "2015-02-26T03:19:25.000Z",
            site: "YouTube",
            size: 1080,
            type: "Trailer",
            official: false,
            id: "5e382d1b4ca676001453826d"
        ),
        Video(
            iso639_1: "en",
            iso3166_1: "US",
            name: "Fight Club – Teaser Trailer",
            key: "hzfvYSIIgyc",
            publishedAt: "2014-12-01T12:00:00.000Z",
            site: "YouTube",
            size: 720,
            type: "Teaser",
            official: false,
            id: "4a123abcdc3a3685448000011"
        ),
        Video(
            iso639_1: "en",
            iso3166_1: "US",
            name: "Fight Club – Featurette: Behind the Scenes",
            key: "XYZ123feature",
            publishedAt: "2015-03-01T10:10:10.000Z",
            site: "YouTube",
            size: 480,
            type: "Featurette",
            official: false,
            id: "5e382d1b4ca676001453826e"
        )
    ]
}
