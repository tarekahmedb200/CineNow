//
//  Article.swift
//  CineNow
//
//  Created by tarek ahmed on 30/07/2025.
//

import Foundation


struct NewsResponse: Codable {
    let status: String
    let totalResults: Int
    let articles: [Article]
}

// MARK: - Article
struct Article: Codable, Identifiable, Hashable {
    
    let id = UUID()
    let source: Source
    let author: String?
    let title: String
    let description: String?
    let url: String
    let urlToImage: String?
    let publishedAt: String
    let content: String?
    
    enum CodingKeys: String, CodingKey {
        case source, author, title, description, url, urlToImage, publishedAt, content
    }
    
    static func == (lhs: Article, rhs: Article) -> Bool {
        lhs.id == rhs.id
    }
    
    var imageURL: URL? {
        guard let urlString = urlToImage else { return nil }
        return URL(string: urlString)
    }
}

struct Source: Codable, Hashable {
    let id: String?
    let name: String
}

extension Article {
    static var mockArticles: [Article] {
        return [
            Article(
                source: Source(id: "bbc-news", name: "BBC News"),
                author: "BBC News",
                title: "Global tech summit announces new AI safety measures",
                description: "World leaders agree on new framework for artificial intelligence regulation at annual summit.",
                url: "https://www.bbc.com/news/technology-12345678",
                urlToImage: "https://ichef.bbci.co.uk/news/1024/branded_news/ABCD/production/_12345678_techsummit.jpg",
                publishedAt: "2025-07-30T12:00:00Z",
                content: "The annual Global Tech Summit concluded today with landmark agreements on AI safety. Over 50 countries signed the new framework which establishes basic principles for artificial intelligence development… [+1256 chars]"
            ),
            Article(
                source: Source(id: "cnn", name: "CNN"),
                author: "John Smith",
                title: "Stock markets reach record highs amid economic recovery",
                description: "Major indices surge as positive economic indicators continue to show strong post-pandemic recovery.",
                url: "https://www.cnn.com/2025/07/30/business/markets-record-high",
                urlToImage: "https://cdn.cnn.com/cnnnext/dam/assets/250730123456-stock-market-floor-super-tease.jpg",
                publishedAt: "2025-07-30T11:30:00Z",
                content: "Global stock markets soared to new record highs today, with the S&P 500 crossing the 6,000 mark for the first time. Analysts attribute the gains to stronger-than-expected corporate earnings and… [+987 chars]"
            ),
            Article(
                source: Source(id: "the-verge", name: "The Verge"),
                author: "Sarah Johnson",
                title: "New smartphone breaks battery life records",
                description: "Latest flagship device promises up to 48 hours of heavy use on a single charge.",
                url: "https://www.theverge.com/2025/7/30/new-smartphone-battery-record",
                urlToImage: "https://cdn.vox-cdn.com/thumbor/XYZ123/new-smartphone.jpg",
                publishedAt: "2025-07-30T10:15:00Z",
                content: "The tech company unveiled its newest smartphone today, featuring breakthrough battery technology that allows for two full days of heavy usage. Early tests show the device lasting significantly longer… [+876 chars]"
            ),
            Article(
                source: Source(id: "reuters", name: "Reuters"),
                author: "Michael Brown",
                title: "Climate agreement sees major emissions pledges",
                description: "Over 100 countries commit to new carbon reduction targets at international conference.",
                url: "https://www.reuters.com/climate-agreement-2025",
                urlToImage: "https://www.reuters.com/resizer/ABC123/climate-summit.jpg",
                publishedAt: "2025-07-30T09:45:00Z",
                content: "A landmark climate agreement was reached today as nations representing over 80% of global emissions pledged deeper cuts. The agreement includes new mechanisms for verifying compliance and… [+1123 chars]"
            ),
            Article(
                source: Source(id: "associated-press", name: "Associated Press"),
                author: "Jennifer Lee",
                title: "Breakthrough in renewable energy storage announced",
                description: "Scientists develop new battery technology that could revolutionize clean energy.",
                url: "https://apnews.com/renewable-energy-breakthrough",
                urlToImage: "https://storage.googleapis.com/afs-prod/media/XYZ456/energy-storage.jpg",
                publishedAt: "2025-07-30T08:30:00Z",
                content: "Researchers at a leading university have developed a new energy storage system that addresses one of renewable energy's biggest challenges. The technology promises to make wind and solar power… [+765 chars]"
            ),
            Article(
                source: Source(id: "techcrunch", name: "TechCrunch"),
                author: "Alex Williams",
                title: "Major social media platform announces complete redesign",
                description: "Popular network unveils new interface focused on privacy and well-being features.",
                url: "https://techcrunch.com/social-media-redesign-2025",
                urlToImage: "https://techcrunch.com/wp-content/uploads/2025/07/new-social-design.jpg",
                publishedAt: "2025-07-30T07:20:00Z",
                content: "One of the world's largest social media platforms revealed a complete overhaul of its user interface today. The redesign emphasizes user control over algorithms and introduces several new… [+654 chars]"
            ),
            Article(
                source: Source(id: "bloomberg", name: "Bloomberg"),
                author: "Robert Chen",
                title: "Central banks signal potential rate cuts ahead",
                description: "Policy makers hint at monetary easing as inflation concerns ease globally.",
                url: "https://www.bloomberg.com/central-banks-rate-cuts",
                urlToImage: "https://assets.bwbx.io/images/ABC123/social.jpg",
                publishedAt: "2025-07-30T06:15:00Z",
                content: "Several major central banks indicated today they may begin cutting interest rates in the coming months. The coordinated messaging comes as inflation metrics in most developed economies have fallen… [+890 chars]"
            ),
            Article(
                source: Source(id: "wired", name: "Wired"),
                author: "Emily Zhang",
                title: "New study reveals surprising findings about screen time",
                description: "Research challenges conventional wisdom about technology's impact on mental health.",
                url: "https://www.wired.com/screen-time-study-2025",
                urlToImage: "https://media.wired.com/photos/XYZ789/16:9/w_1200,c_limit/screen-time.jpg",
                publishedAt: "2025-07-30T05:10:00Z",
                content: "A comprehensive new study published today in a leading scientific journal presents findings that contradict many common assumptions about screen time. The research, which followed thousands of… [+723 chars]"
            )
        ]
    }
}
