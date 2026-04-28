//
//  NewsViewModel.swift
//  NewsHub
//
//  Created by KESHAV  on 28/04/26.
//


import Foundation

// @MainActor ensures all UI updates happen on main thread
@MainActor
class NewsViewModel: ObservableObject {
    
    // @Published — Views automatically update when these change
    @Published var articles: [Article] = []        // stores all fetched articles
    @Published var isLoading: Bool = false         // true while fetching data
    @Published var errorMessage: String? = nil     // stores error if something goes wrong
    @Published var searchText: String = ""         // stores what user types in search
    
    // Our networking layer from Step 6
    private let newsService = NewsService()
    
    // Currently selected category
    @Published var selectedCategory: String = "general"
    
    // All available categories
    let categories = ["general", "business", "technology", "sports", "health", "entertainment", "science"]
    
    // This runs when ViewModel is first created
    init() {
        Task {
            await fetchTopHeadlines()
        }
    }
    
    // Fetches top headlines from API
    func fetchTopHeadlines() async {
        
        // Show loading spinner
        isLoading = true
        
        // Clear any previous error
        errorMessage = nil
        
        // do-try-catch — attempt the network call safely
        do {
            // Call our NewsService
            let fetchedArticles = try await newsService.fetchTopHeadlines(category: selectedCategory)
            
            // Store the articles — @Published will notify Views
            self.articles = fetchedArticles
            
        } catch {
            // If anything went wrong, store the error message
            self.errorMessage = "Failed to load news: \(error.localizedDescription)"
        }
        
        // Hide loading spinner
        isLoading = false
    }
    
    // Search news by keyword
    func searchNews() async {
        
        // Don't search if text is empty
        guard !searchText.isEmpty else {
            await fetchTopHeadlines()
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        do {
            let fetchedArticles = try await newsService.searchNews(query: searchText)
            self.articles = fetchedArticles
        } catch {
            self.errorMessage = "Search failed: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
    
    // Called when user changes category
    func changeCategory(_ category: String) async {
        selectedCategory = category
        await fetchTopHeadlines()
    }
}
