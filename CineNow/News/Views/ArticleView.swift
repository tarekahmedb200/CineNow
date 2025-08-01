//
//  ArticleView.swift
//  CineNow
//
//  Created by tarek ahmed on 30/07/2025.
//

import SwiftUI
import Kingfisher

struct ArticleView: View {
    let article: Article
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                
                ZStack {
                    // Article Image
                    createBackgroundImage()
                        .frame(height: 250)
                       
                       
                    VStack(alignment: .leading) {
                        
                        HStack {
                            
                            Button(action: {
                                dismiss()
                            }) {
                                HStack(spacing: 6) {
                                    Image(systemName: "chevron.left")
                                        .font(.largeTitle)
                                        .fontWeight(.medium)
                                }
                                .foregroundColor(.white)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(Color.black.opacity(0.6))
                                .cornerRadius(20)
                            }
                            
                            
                            Spacer()
                        }
                        .padding(.vertical, 40)
                        
                        Spacer()
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .frame(maxHeight: .infinity)
                    
                }
                .ignoresSafeArea(.all)
               
                
                // Content Container
                VStack(alignment: .leading, spacing: 16) {
                    // Title
                    Text(article.title)
                        .font(.title)
                        .fontWeight(.bold)
                        .lineLimit(nil)
                    
                    // Author and Date
                    HStack {
                        if let author = article.author {
                            Text("By \(author)")
                                .font(.subheadline)
                        }
                        
                        Spacer()
                        
                        Text(formattedDate)
                            .font(.caption)
                    }
                    
                    // Source
                    HStack {
                        Circle()
                            .fill(Color.blue)
                            .frame(width: 6, height: 6)
                        
                        Text(article.source.name)
                            .font(.caption)
                            .fontWeight(.medium)
                    }
                    
                    Divider()
                        .padding(.vertical, 8)
                    
                    // Description
                    if let description = article.description {
                        Text(description)
                            .font(.body)
                            .lineSpacing(4)
                    }
                    
                    // Content
                    if let content = article.content {
                        Text(content)
                            .font(.body)
                            .lineSpacing(6)
                    }
                    
                    // Read More Button
                    Button(action: {
                        // Open full article in browser
                        if let url = URL(string: article.url) {
                            UIApplication.shared.open(url)
                        }
                    }) {
                        HStack {
                            Text("Read Full Article")
                                .fontWeight(.medium)
                            
                            Image(systemName: "arrow.up.right")
                                .font(.caption)
                        }
                        
                        .padding(.vertical, 12)
                        .padding(.horizontal, 20)
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(8)
                    }
                    .padding(.top, 8)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 24)
            }
        }
        .foregroundStyle(.white)
        .background(Color.appBackGround)
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
    }
    
    @ViewBuilder
    fileprivate func createBackgroundImage() -> some View {
        if let imageURL = article.imageURL {
            KFImage(imageURL)
                .placeholder {
                    Rectangle()
                        .foregroundColor(.gray.opacity(0.3))
                        .overlay {
                            Image(systemName: "photo")
                                .font(.system(size: 40))
                                .foregroundColor(.gray)
                        }
                }
                .resizable()
        } else {
            Rectangle()
                .foregroundColor(.gray.opacity(0.3))
                .overlay {
                    Image(systemName: "photo")
                        .font(.system(size: 40))
                        .foregroundColor(.gray)
                }
        }
    }
    
    private var formattedDate: String {
        let formatter = ISO8601DateFormatter()
        if let date = formatter.date(from: article.publishedAt) {
            let displayFormatter = DateFormatter()
            displayFormatter.dateStyle = .medium
            displayFormatter.timeStyle = .short
            return displayFormatter.string(from: date)
        }
        return article.publishedAt
    }
}


#Preview {
    ArticleView(article: Article.mockArticles[0])
}
