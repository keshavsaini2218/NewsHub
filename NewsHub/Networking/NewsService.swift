//
//  NewsService.swift
//  NewsHub
//
//  Created by KESHAV  on 28/04/26.
//

import Foundation

// This class is responsible for all API calls
class NewsService {
    
    // Your API key from newsapi.org
    private let apiKey = "e7ee572a1a3d4e67ad8a7b3318c2e091"
    
    // Base URL of the API
    private let baseURL = "https://newsapi.org/v2"
    
    // This function fetches top headlines
    // 'async' means it runs in the background
    // 'throws' means it can fail and will throw an error
    func fetchTopHeadlines(category: String = "general") async throws -> [Article] {
        
        // Step 1: Build the URL
        let urlString = "\(baseURL)/top-headlines?country=us&category=\(category)&apiKey=\(apiKey)"
        
        // Step 2: Convert String to URL
        // If URL is invalid, throw an error
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        // Step 3: Make the network request
        // 'await' pauses here until data comes back
        let (data, _) = try await URLSession.shared.data(from: url)
        
        // Step 4: Decode JSON into our Swift structs
        let decoder = JSONDecoder()
        let response = try decoder.decode(NewsResponse.self, from: data)
        
        // Step 5: Return the articles array
        return response.articles
    }
    
    // This function searches news by keyword
    func searchNews(query: String) async throws -> [Article] {
        
        // Replace spaces with %20 for URL
        let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? query
        
        let urlString = "\(baseURL)/everything?q=\(encodedQuery)&sortBy=publishedAt&apiKey=\(apiKey)"
        
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let decoder = JSONDecoder()
        let response = try decoder.decode(NewsResponse.self, from: data)
        
        return response.articles
    }
}
