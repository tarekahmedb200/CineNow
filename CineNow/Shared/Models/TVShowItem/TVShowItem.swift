//
//  TVShowResponse.swift
//  CineNow
//
//  Created by tarek ahmed on 29/07/2025.
//

import Foundation


struct TVShowResponse: Codable {
    let page: Int
    let results: [TVShowItem]
    let totalResults: Int
    
    enum CodingKeys: String ,CodingKey {
        case page
        case results
        case totalResults = "total_results"
    }
}

struct TVShowItem: Identifiable, Codable , Hashable {
    let id : Int
    let name: String
    let originalName: String
    let overview: String
    let posterPath: String?
    let genreIds: [Int]
    let firstAirDate: String
    let voteAverage: Double
    
    enum CodingKeys: String, CodingKey {
        case id,name, overview
        case originalName = "original_name"
        case posterPath = "poster_path"
        case genreIds = "genre_ids"
        case firstAirDate = "first_air_date"
        case voteAverage = "vote_average"
    }
    
    func getPosterURL(with imageSize: ImageSizeUrls) -> URL? {
        guard let posterPath = posterPath else { return nil }
        let URLString = "\(APIConstants.imageHost)\(imageSize.rawValue)\(posterPath)"
        return URL(string: URLString)
    }
    
    
    var tvGenres : [String] {
        return Genre.names(for: genreIds)
    }
    
}

extension TVShowItem {
    static var mockData: [TVShowItem] {
        return [
            TVShowItem(
                id: 1399,
                name: "Game of Thrones",
                originalName: "Game of Thrones",
                overview: "Seven noble families fight for control of the mythical land of Westeros. Friction between the houses leads to full-scale war. All while a very ancient evil awakens in the farthest north. Amidst the war, a neglected military order of misfits, the Night's Watch, is all that stands between the realms of men and icy horrors beyond.",
                posterPath: "/7WUHnWGx5OO145IRxPDUkQSh4C7.jpg",
                genreIds: [10765, 18, 10759],
                firstAirDate: "2011-04-17",
                voteAverage: 8.3
            ),
            TVShowItem(
                id: 94605,
                name: "Arcane",
                originalName: "Arcane",
                overview: "Amid the stark discord of twin cities Piltover and Zaun, two sisters fight on rival sides of a war between magic technologies and clashing convictions.",
                posterPath: "/fqldf2t8ztc9aiwn3k6mlX3tvRT.jpg",
                genreIds: [16, 18, 10765],
                firstAirDate: "2021-11-06",
                voteAverage: 8.7
            ),
            TVShowItem(
                id: 1396,
                name: "Breaking Bad",
                originalName: "Breaking Bad",
                overview: "Walter White, a New Mexico chemistry teacher, is diagnosed with Stage III cancer and given a prognosis of only two years left to live. He becomes filled with a sense of fearlessness and an unrelenting desire to secure his family's financial future at any cost as he enters the dangerous world of drugs and crime.",
                posterPath: "/3xnWaLQjelJDDF7LT1WBo6f4BRe.jpg",
                genreIds: [18, 80],
                firstAirDate: "2008-01-20",
                voteAverage: 9.0
            ),
            TVShowItem(
                id: 66732,
                name: "Stranger Things",
                originalName: "Stranger Things",
                overview: "When a young boy vanishes, a small town uncovers a mystery involving secret experiments, terrifying supernatural forces, and one strange little girl.",
                posterPath: "/49WJfeN0moxb9IPfGn8AIqMGskD.jpg",
                genreIds: [18, 10765, 9648],
                firstAirDate: "2016-07-15",
                voteAverage: 8.6
            ),
            TVShowItem(
                id: 85271,
                name: "WandaVision",
                originalName: "WandaVision",
                overview: "Wanda Maximoff and Vision—two super-powered beings living idealized suburban lives—begin to suspect that everything is not as it seems.",
                posterPath: "/glKDfE6btIRcVB5zrjspRIs4r52.jpg",
                genreIds: [10765, 9648, 18],
                firstAirDate: "2021-01-15",
                voteAverage: 8.2
            ),
            TVShowItem(
                id: 1402,
                name: "The Walking Dead",
                originalName: "The Walking Dead",
                overview: "Sheriff's deputy Rick Grimes awakens from a coma to find a post-apocalyptic world dominated by flesh-eating zombies. He sets out to find his family and encounters many other survivors along the way.",
                posterPath: "/rqeYMLryjcawh2JeRpCVUDXYM5b.jpg",
                genreIds: [18, 10759, 10765],
                firstAirDate: "2010-10-31",
                voteAverage: 8.1
            ),
            TVShowItem(
                id: 71712,
                name: "The Good Place",
                originalName: "The Good Place",
                overview: "Eleanor Shellstrop, an ordinary woman who, through an extraordinary string of events, enters the afterlife where she comes to realize that she hasn't been a very good person.",
                posterPath: "/qIhsuhoIYR5yTnDta0IL4senbeN.jpg",
                genreIds: [35, 10765],
                firstAirDate: "2016-09-19",
                voteAverage: 8.2
            ),
            TVShowItem(
                id: 60735,
                name: "The Flash",
                originalName: "The Flash",
                overview: "After a particle accelerator causes a freak storm, CSI Investigator Barry Allen is struck by lightning and falls into a coma. Months later he awakens with the power of super speed, granting him the ability to move through Central City like an unseen guardian angel.",
                posterPath: "/lJA2RCMfsWoskqlQhXPSLFQGXEJ.jpg",
                genreIds: [18, 10765],
                firstAirDate: "2014-10-07",
                voteAverage: 7.7
            ),
            TVShowItem(
                id: 2316,
                name: "The Office",
                originalName: "The Office",
                overview: "The everyday lives of office employees in the Scranton, Pennsylvania branch of the fictional Dunder Mifflin Paper Company.",
                posterPath: "/7DJKHzAi83BmQrWLrYYOqcoKfhR.jpg",
                genreIds: [35],
                firstAirDate: "2005-03-24",
                voteAverage: 8.3
            ),
            TVShowItem(
                id: 1418,
                name: "The Big Bang Theory",
                originalName: "The Big Bang Theory",
                overview: "The sitcom is centered on five characters living in Pasadena, California: roommates Leonard Hofstadter and Sheldon Cooper; Penny, a waitress and aspiring actress who lives across the hall; and Leonard and Sheldon's equally geeky and socially awkward friends and co-workers, mechanical engineer Howard Wolowitz and astrophysicist Raj Koothrappali.",
                posterPath: "/ooBGRQBdbGzBxAVfExiO8r7kloA.jpg",
                genreIds: [35],
                firstAirDate: "2007-09-24",
                voteAverage: 7.9
            ),
            TVShowItem(
                id: 456,
                name: "The Simpsons",
                originalName: "The Simpsons",
                overview: "Set in Springfield, the average American town, the show focuses on the antics and everyday adventures of the Simpson family; Homer, Marge, Bart, Lisa and Maggie, as well as a virtual cast of thousands.",
                posterPath: "/KoFnlbXA9N4m2J2dPLHRaWCnjEV.jpg",
                genreIds: [16, 35],
                firstAirDate: "1989-12-17",
                voteAverage: 8.0
            ),
            TVShowItem(
                id: 95057,
                name: "Superman & Lois",
                originalName: "Superman & Lois",
                overview: "After years of facing megalomaniacal supervillains, monsters wreaking havoc on Metropolis, and alien invaders intent on wiping out the human race, The Man of Steel aka Clark Kent and Lois Lane come face to face with one of their greatest challenges ever: dealing with all the stress, pressures and complexities that come with being working parents in today's society.",
                posterPath: "/vlv1gn98GqMnKHLSh0dNciqGfBl.jpg",
                genreIds: [18, 10765],
                firstAirDate: "2021-02-23",
                voteAverage: 8.1
            ),
            TVShowItem(
                id: 100088,
                name: "The Last of Us",
                originalName: "The Last of Us",
                overview: "Twenty years after modern civilization has been destroyed, Joel, a hardened survivor, is hired to smuggle Ellie, a 14-year-old girl, out of an oppressive quarantine zone. What starts as a small job soon becomes a brutal, heartbreaking journey, as they both must traverse the United States and depend on each other for survival.",
                posterPath: "/uKvVjHNqB5VmOrdxqAt2F7J78ED.jpg",
                genreIds: [18, 10765],
                firstAirDate: "2023-01-15",
                voteAverage: 8.8
            ),
            TVShowItem(
                id: 999,
                name: "Test Show",
                originalName: "Test Show Original",
                overview: "A test show with no poster for testing purposes.",
                posterPath: nil,
                genreIds: [35, 18],
                firstAirDate: "2024-01-01",
                voteAverage: 5.0
            ),
            TVShowItem(
                id: 1000,
                name: "Short Overview Show",
                originalName: "Short Overview Show",
                overview: "Brief.",
                posterPath: "/testPoster.jpg",
                genreIds: [],
                firstAirDate: "2023-12-25",
                voteAverage: 7.5
            )
        ]
    }
}
