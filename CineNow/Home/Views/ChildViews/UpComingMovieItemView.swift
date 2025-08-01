//
//  UpComingMovieItemView.swift
//  CineNow
//
//  Created by tarek ahmed on 22/07/2025.
//

import SwiftUI
import Kingfisher

struct UpComingMovieItemView: View {
    
    var movie: MovieItem
    
    var body: some View {
        ZStack {
            createBackGroundPoster()
            createContent()
        }
        .clipShape(RoundedRectangle(cornerRadius: 20))
        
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
        return VStack(alignment: .leading) {
            
            Spacer()
            
            VStack(alignment: .leading,spacing: 15) {
                Text(movie.title)
                    .font(.title)
                    .bold()
                
                HStack {
                    
                    Image(systemName: "star.fill")
                        .font(.title3)
                        .foregroundStyle(.orange)
                    
                    Text(movie.ranking,format: .number)
                    
                    Text(movie.releaseDate)
                        .font(.title3)
                }
                
                GenreListView(genres: movie.movieGenres)
                
            }
            .foregroundStyle(.white)
            .padding(.bottom,60)
        }
        .frame(maxWidth: .infinity,alignment: .leading)
        .frame(maxHeight: .infinity)
        .padding()
        .background(LinearGradient(colors: [.black.opacity(0.5),.black.opacity(0.3)], startPoint: .top, endPoint: .bottom))
    }
    
    
}

#Preview {
    UpComingMovieItemView(movie: MovieItem.mockMovies[0])
}


