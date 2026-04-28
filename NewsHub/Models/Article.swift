//
//  Article.swift
//  NewsHub
//
//  Created by KESHAV  on 28/04/26.
//

import Foundation

// This represents a single news article
struct Article: Codable, Hashable ,Identifiable {
    
    // Identifiable requires an id — we use UUID to generate a unique one
    var id = UUID()
    
    let title: String
    let description: String?      // Optional because some articles don't have description
    let urlToImage: String?       // Optional because some articles don't have image
    let url: String               // Link to full article
    let publishedAt: String       // Date article was published
    
    let source: Source            // Which news source published it
    
    // Tells Swift which JSON keys map to which properties
    // JSON uses "title", "description" etc. — same as our properties
    enum CodingKeys: String, CodingKey {
        case title
        case description
        case urlToImage
        case url
        case publishedAt
        case source
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }

    static func == (lhs: Article, rhs: Article) -> Bool {
        lhs.id == rhs.id
    }
}

// Every article has a source (e.g. BBC, CNN)
struct Source: Codable {
    let name: String
}

// This represents the full API response
// NewsAPI returns: { "articles": [ {...}, {...} ] }
struct NewsResponse: Codable {
    let articles: [Article]
}
