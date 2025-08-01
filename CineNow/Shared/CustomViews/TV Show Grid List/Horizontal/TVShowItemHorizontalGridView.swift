//
//  TVShowItemHorizontalGridView.swift
//  CineNow
//
//  Created by tarek ahmed on 30/07/2025.
//

import Foundation
import SwiftUI
import Kingfisher

struct TVShowItemHorizontalGridView : View {
    
    var tvShow: TVShowItem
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
        
        if let posterURL = tvShow.getPosterURL(with: .w500) {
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
                
                Text(tvShow.originalName)
                    .font(.title3)
                    .bold()
                    .fixedSize(horizontal: false, vertical: true)
                
                HStack {
                    Text(tvShow.firstAirDate)
                        .font(.title3)
                    
                    Spacer()
                    
                    Image(systemName: "star.fill")
                        .font(.title3)
                        .foregroundStyle(.orange)
                    Text(tvShow.voteAverage,format: .number)
                }
                
                GenreListView(genres: tvShow.tvGenres)
                    .padding(.vertical)
                
            }
            .foregroundStyle(.white)
        }
        .padding()
        .background(detailsViewColor)
    }
    
}


#Preview {
    TVShowItemHorizontalGridView(tvShow: TVShowItem.mockData[0])
}
