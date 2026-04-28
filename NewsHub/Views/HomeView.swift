import SwiftUI

struct HomeView: View {
    
    @StateObject private var viewModel = NewsViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                
                // MARK: - Custom Header
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 12) {
                        
                        // Newspaper Icon
                        Image(systemName: "newspaper.fill")
                            .font(.system(size: 36))
                            .foregroundColor(.white)
                        
                        VStack(alignment: .leading, spacing: 2) {
                            // Title: NEWS (light) + HUB (bold)
                            HStack(spacing: 0) {
                                Text("News")
                                    .font(.system(size: 36))
                                    .fontWeight(.regular)
                                    .foregroundColor(.white)
                                Text("Hub")
                                    .font(.system(size: 36))
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                            }
                            // Date below title
                            Text(formattedDate())
                                .font(.system(size: 16))
                                .foregroundColor(.white.opacity(0.85))
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 60)
                    .padding(.bottom, 12)
                    
                    // MARK: - Search Bar inside header
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(Color(hex: "90ae85"))
                        
                        TextField("Search news...", text: $viewModel.searchText)
                            .foregroundColor(.primary)
                            .onSubmit {
                                Task {
                                    await viewModel.searchNews()
                                }
                            }
                        
                        // Clear button — only visible when text is typed
                        if !viewModel.searchText.isEmpty {
                            Button {
                                viewModel.searchText = ""
                                Task {
                                    await viewModel.fetchTopHeadlines()
                                }
                            } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    .padding(12)
                    .background(Color("OffWhite"))
                    .cornerRadius(12)
                    .padding(.horizontal, 20)
                    .padding(.bottom, 12)
                }
                .background(Color("SageGreen"))
                .clipShape(
                    RoundedCorner(radius: 24, corners: [.bottomLeft, .bottomRight])
                )
                .ignoresSafeArea(edges: .top)
                
                // MARK: - Category Picker
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(viewModel.categories, id: \.self) { category in
                            Button {
                                Task {
                                    await viewModel.changeCategory(category)
                                }
                            } label: {
                                Text(category.capitalized)
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(
                                        viewModel.selectedCategory == category
                                        ? Color("SageGreen")
                                        : Color("SoftGrey")
                                    )
                                    .foregroundColor(
                                        viewModel.selectedCategory == category
                                        ? .white
                                        : .primary
                                    )
                                    .cornerRadius(20)
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 10)
                }
                .padding(.top, -20)
                
                // MARK: - News List
                if viewModel.isLoading {
                    Spacer()
                    ProgressView("Loading news...")
                        .tint(Color("SageGreen"))
                    Spacer()
                    
                } else if let error = viewModel.errorMessage {
                    Spacer()
                    VStack(spacing: 12) {
                        Image(systemName: "wifi.slash")
                            .font(.largeTitle)
                            .foregroundColor(Color("SageGreen"))
                        Text(error)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.secondary)
                        Button("Try Again") {
                            Task {
                                await viewModel.fetchTopHeadlines()
                            }
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(Color("SageGreen"))
                    }
                    .padding()
                    Spacer()
                    
                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(viewModel.articles) { article in
                                NavigationLink(value: article) {
                                    NewsCardView(article: article)
                                        .padding(.horizontal)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.vertical)
                    }
                    .navigationDestination(for: Article.self) { article in
                        ArticleDetailView(article: article)
                    }
                }
            }
            .navigationBarHidden(true)
            .background(Color("CreamLight").ignoresSafeArea())
        }
    }
    
    // MARK: - Helper: Formatted Date
    func formattedDate() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, MMM d"
        return formatter.string(from: Date())
    }
}
