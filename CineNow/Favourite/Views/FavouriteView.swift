//
//  FavouriteView.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import SwiftUI

struct FavouriteView: View {
    
    @StateObject var viewModel = FavouriteViewModel()
    @Binding var navigationPath : NavigationPath
    
    var body: some View {
        
        VStack {
            
            getMediaFilterView()
            
            Spacer()
            
            getListView()
        }
        .navigationDestination(for: MovieItem.self, destination: { movieItem in
            MovieDetailsView(viewModel: MovieDetailsViewModel(movieID: movieItem.id), navigationPath: $navigationPath)
        })
        .navigationDestination(for: TVShowItem.self, destination: { tvShowItem in
            TVShowDetailsView(viewModel: TVShowDetailsViewModel(tvShowID: tvShowItem.id))
        })
        .background(Color.appBackGround)
        
    }
    
    fileprivate func getMediaFilterView() -> ScrollView<some View> {
        return ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(MediaType.allCases,id: \.self) { type in
                    Text(type.rawValue)
                        .lineLimit(1)
                        .font(.subheadline)
                        .padding(.horizontal)
                        .padding(.vertical, 5)
                        .foregroundColor(.white)
                        .bold()
                        .background {
                            RoundedRectangle(cornerSize: CGSize(width: 10, height: 10))
                                .fill(viewModel.selectedMediaType == type ? Color.yellow : Color.black)
                        }
                        .onTapGesture {
                            viewModel.selectedMediaType = type
                        }
                }
            }
            .padding()
        }
    }
    
    
    @ViewBuilder
    func getListView() -> some View {
        switch viewModel.selectedMediaType {
            
        case .movie:
            MovieRowListView(
                movies: viewModel.favouriteMovies,
                sectionName: .results,
                loadMore: {
                    Task {
                        await viewModel.loadMoreMovies()
                    }
                }, itemSelected: { movieItem in
                    navigationPath.append(movieItem)
                }
            )
        case .tvShow:
            TVShowRowListView(
                tvShows: viewModel.favouriteTVShows,
                sectionName: .results,
                loadMore: {
                    Task {
                        await viewModel.loadMoreTVShows()
                    }
                },
                itemSelected: { tvShow in
                    navigationPath.append(tvShow)
                }
            )
        }
    }
    
}

#Preview {
    FavouriteView(navigationPath: .constant(NavigationPath()))
}

