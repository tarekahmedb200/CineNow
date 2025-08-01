//
//  MovieItemView.swift
//  CineNow
//
//  Created by tarek ahmed on 26/07/2025.
//

import Foundation
import SwiftUI
import Kingfisher

struct MovieItemHorizontalGridView : View {
    
    var movie: MovieItem
    let detailsViewColor = Color(red: 22/255, green: 24/255, blue: 28/255)
    
    var body: some View {
        
        VStack(spacing: 0) {
            createBackGroundPoster()
                .frame(height: 400)
            
            createContent()
        }
        
    }
    
    @ViewBuilder
    fileprivate func createBackGroundPoster() -> some View {
        
        if let posterURL = movie.getPosterURL(with: .w500) {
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
        return VStack(alignment: .center) {
            
            Spacer()
            
            VStack(alignment: .leading,spacing: 15) {
                
                Text(movie.title)
                    .font(.title3)
                    .bold()
                    .fixedSize(horizontal: false, vertical: true)
                
                HStack {
                    Text(movie.releaseDate)
                        .font(.title3)
                    
                    Spacer()
                    
                    Image(systemName: "star.fill")
                        .font(.title3)
                        .foregroundStyle(.orange)
                    Text(movie.ranking,format: .number)
                }
                
                GenreListView(genres: movie.movieGenres)
                    .padding(.vertical)
                
            }
            .foregroundStyle(.white)
        }
        .padding()
        .background(detailsViewColor)
    }
    
}


#Preview {
    MovieItemHorizontalGridView(movie: MovieItem.mockMovies[0])
}
