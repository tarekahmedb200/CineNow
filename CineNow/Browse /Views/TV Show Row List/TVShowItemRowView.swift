//
//  TVShowItemRowView.swift
//  CineNow
//
//  Created by tarek ahmed on 29/07/2025.
//

import SwiftUI
import Kingfisher

struct TVShowItemRowView: View {
 
    var tvShow: TVShowItem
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
        
        if let posterURL = tvShow.getPosterURL(with: .w185) {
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
            
            Text(tvShow.originalName)
                .font(.headline)
                .lineLimit(2)
                .bold()
                .fixedSize(horizontal: false, vertical: true)
            
            Text(tvShow.tvGenres.first ?? "")
                .font(.subheadline)
                .fixedSize(horizontal: false, vertical: true)
            
            HStack(spacing:20) {
                Text(tvShow.firstAirDate)
                    .font(.subheadline)
                
                HStack(spacing: 2) {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.orange)
                    
                    Text(tvShow.voteAverage,format: .number)
                }
            }
            .font(.subheadline)
            
        }
    }
    
}


#Preview {
    MovieItemRowView(movie: MovieItem.mockMovies[1])
    
}
