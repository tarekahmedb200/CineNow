//
//  MovieItemVerticalGridView.swift
//  CineNow
//
//  Created by tarek ahmed on 30/07/2025.
//

import SwiftUI
import Kingfisher

struct MovieItemVerticalGridView: View {
    
    var movie: MovieItem
    let detailsViewColor = Color(red: 22/255, green: 24/255, blue: 28/255)
    
    var body: some View {
        
        VStack(spacing: 0) {
            createBackGroundPoster()
            createContent()
        }
        .clipShape(RoundedRectangle(cornerRadius: 10))
        
    }
    
    @ViewBuilder
    fileprivate func createBackGroundPoster() -> some View {
        
        if let posterURL = movie.getPosterURL(with: .w300) {
            KFImage(posterURL)
                .placeholder {
                    Rectangle()
                        .foregroundColor(.gray.opacity(0.3))
                        .overlay {
                            Image(systemName: "photo")
                                .foregroundColor(.gray)
                        }
                }
                .resizable()
                .frame(height: 200)
                .frame(maxWidth: .infinity)
                .clipped()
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
        return  VStack(alignment: .leading,spacing: 15) {
            
            Text(movie.title)
                .font(.headline)
                .lineLimit(2)
                .bold()
                .fixedSize(horizontal: false, vertical: true)
            
            HStack(spacing: 5) {
                Image(systemName: "star.fill")
                    .font(.subheadline)
                    .foregroundStyle(.orange)
                
                Text(movie.ranking,format: .number)
                    .font(.subheadline)
            }
            
            Text(movie.movieGenres.first ?? "")
                .font(.subheadline)
                .bold()
            
        }
        .foregroundStyle(.white)
        .padding()
        .frame(maxWidth: .infinity,alignment: .leading)
        .background(detailsViewColor)
    }
    
}


#Preview {
    MovieItemVerticalGridView(movie: MovieItem.mockMovies[0])
}

