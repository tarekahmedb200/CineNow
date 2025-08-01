//
//  MovieImage.swift
//  CineNow
//
//  Created by tarek ahmed on 27/07/2025.
//

import Foundation


struct ImagesResponse: Codable {
    let id: Int
    let backdrops: [MediaImage]
    let posters: [MediaImage]
}

struct MediaImage: Identifiable, Codable {
    let id = UUID()
    let aspectRatio: Double
    let filePath: String
    let height: Int
    let iso639_1: String?
    let voteAverage: Double
    let voteCount: Int
    let width: Int

    enum CodingKeys: String, CodingKey {
        case aspectRatio = "aspect_ratio"
        case filePath = "file_path"
        case height
        case iso639_1
        case voteAverage = "vote_average"
        case voteCount = "vote_count"
        case width
    }
    
    func getPosterURL(with imageSize : ImageSizeUrls) -> URL? {
        let URLString = "\(APIConstants.imageHost)\(imageSize.rawValue)\(filePath)"
        return URL(string: URLString)
    }
}


// MARK: - Mock Data Extension
extension MediaImage {
    static let mockImages: [MediaImage] = [
        MediaImage(
            aspectRatio: 0.667,
            filePath: "/mock_poster_1.jpg",
            height: 1500,
            iso639_1: "en",
            voteAverage: 8.5,
            voteCount: 1024,
            width: 1000
        ),
        MediaImage(
            aspectRatio: 1.778,
            filePath: "/mock_backdrop_1.jpg",
            height: 1080,
            iso639_1: "en",
            voteAverage: 7.8,
            voteCount: 856,
            width: 1920
        ),
        MediaImage(
            aspectRatio: 0.667,
            filePath: "/mock_poster_2.jpg",
            height: 1500,
            iso639_1: nil,
            voteAverage: 9.1,
            voteCount: 2048,
            width: 1000
        ),
        MediaImage(
            aspectRatio: 1.778,
            filePath: "/mock_backdrop_2.jpg",
            height: 1080,
            iso639_1: "es",
            voteAverage: 6.9,
            voteCount: 512,
            width: 1920
        ),
        MediaImage(
            aspectRatio: 0.667,
            filePath: "/mock_poster_3.jpg",
            height: 1500,
            iso639_1: "fr",
            voteAverage: 8.2,
            voteCount: 1536,
            width: 1000
        )
    ]
}
