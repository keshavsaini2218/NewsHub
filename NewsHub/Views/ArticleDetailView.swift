import SwiftUI

struct ArticleDetailView: View {
    
    let article: Article
    @Environment(\.openURL) var openURL
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                // MARK: - Main Card
                VStack(alignment: .leading, spacing: 0) {
                    
                    // MARK: - Image inside card
                    if let imageURL = article.urlToImage,
                       let url = URL(string: imageURL) {
                        AsyncImage(url: url) { phase in
                            switch phase {
                            case .success(let image):
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .frame(height: 220)
                                    .clipped()
                            case .empty:
                                Rectangle()
                                    .fill(Color("SoftGrey"))
                                    .frame(height: 220)
                                    .overlay(
                                        ProgressView()
                                            .tint(Color("SageGreen"))
                                    )
                            case .failure:
                                Rectangle()
                                    .fill(Color("SoftGrey"))
                                    .frame(height: 220)
                                    .overlay(
                                        Image(systemName: "photo")
                                            .font(.largeTitle)
                                            .foregroundColor(Color("SageGreen"))
                                    )
                            @unknown default:
                                EmptyView()
                            }
                        }
                    } else {
                        Rectangle()
                            .fill(Color("SoftGrey"))
                            .frame(height: 220)
                            .overlay(
                                Image(systemName: "photo")
                                    .font(.largeTitle)
                                    .foregroundColor(Color("SageGreen"))
                            )
                    }
                    
                    // MARK: - Card Content
                    VStack(alignment: .leading, spacing: 14) {
                        
                        // Source + Date row
                        HStack {
                            // Source badge
                            Text(article.source.name)
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background(Color("SageGreen"))
                                .cornerRadius(20)
                            
                            Spacer()
                            
                            // Date
                            HStack(spacing: 4) {
                                Image(systemName: "calendar")
                                    .font(.caption)
                                Text(article.publishedAt.prefix(10))
                                    .font(.caption)
                            }
                            .foregroundColor(Color("SageGreen").opacity(0.8))
                        }
                        
                        // Title
                        Text(article.title)
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(.primary)
                            .lineSpacing(4)
                        
                        Divider()
                            .background(Color(hex: "SoftGrey"))
                        
                        // Description
                        if let description = article.description {
                            Text(description)
                                .font(.body)
                                .foregroundColor(.secondary)
                                .lineSpacing(6)
                        }
                        
                        // Read Full Article Button
                        if let url = URL(string: article.url) {
                            Button {
                                openURL(url)
                            } label: {
                                HStack {
                                    Text("Read Full Article")
                                        .fontWeight(.semibold)
                                    Image(systemName: "arrow.up.right")
                                }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color("SageGreen"))
                                .foregroundColor(.white)
                                .cornerRadius(12)
                            }
                        }
                    }
                    .padding(20)
                }
                .background(Color("OffWhite"))
                .cornerRadius(20)
                .shadow(
                    color: Color("SageGreen").opacity(0.2),
                    radius: 12,
                    x: 0,
                    y: 4
                )
                .padding(.horizontal)
            }
            .padding(.vertical, 16)
        }
        .background(Color("CreamLight").ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            // MARK: - Custom Back Button
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    dismiss()
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.left")
                            .fontWeight(.semibold)
                        Text("Back")
                            .fontWeight(.medium)
                    }
                    .foregroundColor(.white)
                }
            }
            
            // MARK: - Navigation Title
            ToolbarItem(placement: .principal) {
                Text(article.source.name)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
            }
        }
        .toolbarBackground(Color("SageGreen"), for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    }
}
