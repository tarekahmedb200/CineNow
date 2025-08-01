//
//  MovieItemRowView.swift
//  CineNow
//
//  Created by tarek ahmed on 29/07/2025.
//

import SwiftUI
import Kingfisher

struct MovieItemRowView: View {
    var movie: MovieItem
    let detailsViewColor = Color(red: 22/255, green: 24/255, blue: 28/255)
    
    var body: some View {
        HStack(alignment: .center,spacing: 15) {
            createBackGroundPoster()
                .frame(width: 100,height: 150)
                .clipShape(RoundedRectangle(cornerSize: CGSize(width: 20, height: 20)))
                .padding(.vertical)
              
            createContent()
            
            Spacer()
        }
        .foregroundStyle(.white)
    }
    
    @ViewBuilder
    fileprivate func createBackGroundPoster() -> some View {
        
        if let posterURL = movie.getPosterURL(with: .w185) {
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
            
            Text(movie.title)
                .font(.headline)
                .lineLimit(2)
                .bold()
                .fixedSize(horizontal: false, vertical: true)
            
            Text(movie.movieGenres.first ?? "")
                .font(.subheadline)
                .fixedSize(horizontal: false, vertical: true)
            
            HStack(spacing:20) {
                Text(movie.releaseDate)
                    .font(.subheadline)
                
                HStack(spacing: 2) {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.orange)
                    
                    Text(movie.ranking,format: .number)
                }
            }
            .font(.subheadline)
            
        }
    }
    
}


#Preview {
    MovieItemRowView(movie: MovieItem.mockMovies[1])
    
}


