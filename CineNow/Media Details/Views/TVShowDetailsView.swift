//
//  TVShowDetailsView.swift
//  CineNow
//
//  Created by tarek ahmed on 30/07/2025.
//

import SwiftUI

import Foundation
import SwiftUI
import Kingfisher

struct TVShowDetailsView: View {
    
    @StateObject var viewModel: TVShowDetailsViewModel
    @Environment(\.dismiss) private var dismiss
    @State var showReviews: Bool = false
    
    var body: some View {
        
        GeometryReader { geometry in
            ScrollView {
                VStack(spacing: 0) {
                    ZStack {
                        createHeaderBackGroundPoster()
                        createHeaderContent()
                    }
                    .ignoresSafeArea(edges: [.top,.leading, .trailing])
                    .frame(height: geometry.size.height * 0.7)
                    
                    getTVShowMoreDetailsView()
                    
                    VideoTrailersListView(items: $viewModel.tvVideos, sectionTitle: SectionName.trailers.rawValue)
                    
                    ScreenShotsListsView(items: $viewModel.tvImages, sectionName: .screenShots)
                    
                    CastListView(items: $viewModel.castMembers, sectionName: .cast) { castMember in
                        
                    }
                    
                    TVShowHorizontalGridListView(
                        items: $viewModel.similarTVShows,
                        sectionTitle: SectionName.similarMovies,
                        showSeeAll: false,
                        seeAllClick: {
                            
                        },itemClick: { tvShow in
                                
                        }
                    )
                    
                }
            }
            .navigationDestination(for: TVShowItem.self, destination: { tvShowItem in
                TVShowDetailsView(viewModel: TVShowDetailsViewModel(tvShowID: tvShowItem.id))
            })
            .sheet(isPresented: $showReviews) {
                ReviewListView(items: $viewModel.tvReviews, sectionName: .reviews)
                    .presentationDetents([.medium, .large])
                    .presentationDragIndicator(.visible)
            }
            .navigationBarBackButtonHidden(true)
            .background(Color.appBackGround)
            .ignoresSafeArea(edges: [.top])
        }
        
        
        
    }
    
    @ViewBuilder
    fileprivate func createHeaderBackGroundPoster() -> some View {
        
        if let posterURL = viewModel.tvShowDetails?.getPosterURL(with: .w500) {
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
    
    fileprivate func createHeaderContent() -> some View {
        return VStack(alignment: .leading) {
            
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
            
            VStack(alignment: .leading, spacing: 15) {
                Text(viewModel.tvShowDetails?.originalName ?? "No Title Available")
                    .font(.title)
                    .bold()
                
                HStack {
                    
                    Image(systemName: "star.fill")
                        .font(.title3)
                        .foregroundStyle(.orange)
                    
                    Text(viewModel.tvShowDetails?.voteAverage ?? 0, format: .number)
                }
                
                GenreListView(genres: viewModel.tvShowDetails?.genresNames ?? [])
                
                // Action buttons
                HStack(spacing: 16) {
                    Button(action: {
                        Task {
                            await viewModel.toggleWatchlist()
                        }
                    }) {
                        HStack(spacing: 8) {
                            Image(systemName: viewModel.isWatchlist ? "bookmark.fill" : "bookmark")
                                .font(.title3)
                            Text("Watchlist")
                                .font(.callout)
                                .fontWeight(.medium)
                        }
                        .foregroundColor(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(viewModel.isWatchlist ? Color.blue.opacity(0.6) : Color.white.opacity(0.2))
                        .cornerRadius(8)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(viewModel.isWatchlist ? Color.blue.opacity(0.3) : Color.white.opacity(0.3), lineWidth: 1)
                        )
                        .animation(.easeInOut(duration: 0.6), value: viewModel.isWatchlist)
                    }
                    
                    Button(action: {
                        
                        Task {
                            await viewModel.toggleFavorite()
                        }
                        
                        
                    }) {
                        HStack(spacing: 8) {
                            Image(systemName: viewModel.isFavorite ? "heart.fill" : "heart")
                                .font(.title3)
                            Text("Favorite")
                                .font(.callout)
                                .fontWeight(.medium)
                        }
                        .foregroundColor(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(viewModel.isFavorite ? Color.red.opacity(0.6) : Color.white.opacity(0.2))
                        .cornerRadius(8)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(viewModel.isFavorite ? Color.red.opacity(0.3) : Color.white.opacity(0.3), lineWidth: 1)
                        )
                        .animation(.easeInOut(duration: 0.6), value: viewModel.isFavorite)
                    }
                    
                    Spacer()
                }
                .padding(.top, 8)
                
                Button(action: {
                    showReviews = true
                }) {
                    HStack(spacing: 8) {
                        Image(systemName: "text.bubble")
                            .font(.title3)
                        Text("Reviews")
                            .font(.callout)
                            .fontWeight(.medium)
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(Color.blue.opacity(0.6))
                    .cornerRadius(8)
                }
                
            }
            .foregroundStyle(.white)
            .padding(.bottom, 60)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(maxHeight: .infinity)
        .padding()
        .background(LinearGradient(colors: [.black.opacity(0.3), .black.opacity(0.7)], startPoint: .top, endPoint: .bottom))
    }
    
    fileprivate func getTVShowMoreDetailsView() -> some View {
        return VStack(alignment: .leading,spacing: 20) {
            
            Text("Show Details")
                .font(.title3)
            
            HStack {
                Text("First Aired:")
                    .font(.subheadline)
                Spacer()
                Text(viewModel.tvShowDetails?.firstAirDate ?? "No Date Available")
                    .font(.headline)
            }
            
            
            HStack {
                Text("Last Aired:")
                    .font(.subheadline)
                Spacer()
                Text(viewModel.tvShowDetails?.lastAirDate ?? "No Date Available")
                    .font(.headline)
            }
            
            HStack {
                Text("Number of Seasons:")
                Spacer()
                Text(viewModel.tvShowDetails?.numberOfSeasons ?? 0, format: .number)
                    .font(.headline)
            }
            
            HStack {
                Text("Number of Episodes:")
                Spacer()
                Text(viewModel.tvShowDetails?.numberOfEpisodes ?? 0, format: .number)
                    .font(.headline)
            }
        }
        .foregroundStyle(.white)
        .padding()
        .background(.black)
        .clipShape (
            RoundedRectangle(cornerSize: CGSize(width: 15, height: 15))
        )
        .padding()
    }
}


#Preview {
    TVShowDetailsView(viewModel: TVShowDetailsViewModel(tvShowID: 925155))
}









