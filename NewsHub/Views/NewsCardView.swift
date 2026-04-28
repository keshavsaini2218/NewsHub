import SwiftUI

struct NewsCardView: View {
    
    let article: Article
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            
            // MARK: - Article Image
            if let imageURL = article.urlToImage,
               let url = URL(string: imageURL) {
                
                AsyncImage(url: url) { phase in
                    switch phase {
                        
                    case .empty:
                        Rectangle()
                            .fill(Color("SoftGrey"))
                            .frame(height: 200)
                            .overlay(
                                ProgressView()
                                    .tint(Color("SageGreen"))
                            )
                        
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(height: 200)
                            .clipped()
                        
                    case .failure:
                        Rectangle()
                            .fill(Color("SoftGrey"))
                            .frame(height: 200)
                            .overlay(
                                Image(systemName: "photo")
                                    .foregroundColor(Color("SageGreen"))
                            )
                        
                    @unknown default:
                        EmptyView()
                    }
                }
                
            } else {
                Rectangle()
                    .fill(Color("SoftGrey"))
                    .frame(height: 200)
                    .overlay(
                        Image(systemName: "photo")
                            .foregroundColor(Color("SageGreen"))
                    )
            }
            
            // MARK: - Article Info
            VStack(alignment: .leading, spacing: 8) {
                
                // Source name
                Text(article.source.name)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(Color("SageGreen"))
                
                // Title
                Text(article.title)
                    .font(.headline)
                    .fontWeight(.bold)
                    .lineLimit(2)
                    .foregroundColor(.primary)
                
                // Description
                if let description = article.description {
                    Text(description)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                }
                
                // Date
                Text(article.publishedAt.prefix(10))
                    .font(.caption)
                    .foregroundColor(Color("SageGreen").opacity(0.8))
            }
            .padding()
        }
        .background(Color("OffWhite"))
        .cornerRadius(16)
        .shadow(color: Color("SageGreen").opacity(0.15), radius: 8, x: 0, y: 3)
    }
}
