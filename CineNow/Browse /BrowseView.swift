//
//  BrowseView.swift
//  CineNow
//
//  Created by tarek ahmed on 29/07/2025.
//

import SwiftUI

struct BrowseView: View {
    
    @StateObject var viewModel = BrowseViewModel()
    @State var navigationPath = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $navigationPath) {
            VStack {
                if !viewModel.searchText.isEmpty {
                    getFilterView()
                }
                
                Spacer()
                
                getListView()
            }
            .navigationDestination(for: MovieItem.self, destination: { movieItem in
                MovieDetailsView(viewModel: MovieDetailsViewModel(movieID: movieItem.id), navigationPath: $navigationPath)
            })
            .navigationDestination(for: CastMember.self, destination: { castMember in
                PersonDetailsView(viewModel: PersonDetailsViewModel(personID: castMember.id), navigationPath: $navigationPath)
            })
            .navigationDestination(for: TVShowItem.self, destination: { tvShowItem in
                TVShowDetailsView(viewModel: TVShowDetailsViewModel(tvShowID: tvShowItem.id))
            })
            .background(Color.appBackGround)
            .searchable(text: $viewModel.searchText, prompt: "Search movies or TV shows or actors....")
        }
    }
    
    fileprivate func getFilterView() -> ScrollView<some View> {
        return ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(BrowseViewModel.SearchType.allCases,id: \.self) { type in
                    Text(type.rawValue)
                        .lineLimit(1)
                        .font(.subheadline)
                        .padding(.horizontal)
                        .padding(.vertical, 5)
                        .foregroundColor(.white)
                        .bold()
                        .background {
                            RoundedRectangle(cornerSize: CGSize(width: 10, height: 10))
                                .fill(viewModel.selectedSearchType == type ? Color.yellow : Color.black)
                        }
                        .onTapGesture {
                            viewModel.selectedSearchType = type
                        }
                        
                    
                }
            }
            .padding()
        }
    }
    
    
    @ViewBuilder
    func getListView() -> some View {
        switch viewModel.selectedSearchType {
        case .movie:
            MovieRowListView(
                movies: viewModel.searchedMovies,
                sectionName: .results,
                loadMore: {
                    Task {
                        await viewModel.loadMoreMovies()
                    }
                }, itemSelected: { movieItem in
                    navigationPath.append(movieItem)
                }
            )
        case .person:
            PersonRowListView(
                persons: viewModel.searchedPeople,
                sectionName: .results,
                loadMore: {
                    Task {
                        await viewModel.loadMoreSearchedPersons()
                    }
                }, itemSelected: { person in
                    navigationPath.append(person)
                }
            )
        case .tvShow:
            TVShowRowListView(
                tvShows: viewModel.searchedTVShows,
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
        case .none:
            MovieVerticalGridListView(items: viewModel.popularMovies, sectionTitle: .popularMovies) { movieItem in
                navigationPath.append(movieItem)
            }
        }
    }
    
}

#Preview {
    BrowseView()
}
