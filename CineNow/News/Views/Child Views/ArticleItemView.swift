//
//  ArticleItemView.swift
//  CineNow
//
//  Created by tarek ahmed on 30/07/2025.
//

import SwiftUI
import Kingfisher

struct ArticleItemView: View {
    
    var article: Article
    
    var body: some View {
        VStack(spacing: 0) {
            createBackGroundPoster()
                .frame(maxWidth: .infinity)
                .frame(height: 300)
            
            createContent()
                .frame(maxWidth: .infinity,alignment: .leading)
        }
        .clipShape(RoundedRectangle(cornerSize: CGSize(width: 20, height: 20)))
    }
    
    
    @ViewBuilder
    fileprivate func createBackGroundPoster() -> some View {
        
        if let imageURL = article.imageURL {
            KFImage(imageURL)
                .placeholder {
                    Rectangle()
                        .foregroundColor(.gray.opacity(0.3))
                        .overlay {
                            Image(systemName: "photo")
                                .foregroundColor(.gray)
                        }
                }
                .resizable()
        } else {
            Rectangle()
                .foregroundColor(.gray.opacity(0.3))
                .overlay {
                    Image(systemName: "photo")
                        .foregroundColor(.gray)
                }
        }
    }
    
    fileprivate func createContent() -> some View {
        return VStack(alignment: .leading,spacing: 15) {
            
            HStack {
                Text(article.source.name)
                    .foregroundStyle(.gray)
                
                Spacer()
                    
                Text(article.publishedAt)
            }
            .font(.subheadline)
            
            Text(article.title)
                .font(.headline)
                .bold()
                .fixedSize(horizontal: false, vertical: true)
            
            
            
        }
        .padding()
        .background(Color.mainComponent)


        .foregroundStyle(.white)
    }
}

#Preview {
    ArticleItemView(article: Article.mockArticles[0])
}
