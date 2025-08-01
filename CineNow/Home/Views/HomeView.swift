//
//  HomeView.swift
//  CineNow
//
//  Created by tarek ahmed on 22/07/2025.
//

import Foundation
import SwiftUI

struct HomeView: View {
    
    enum SeeMoreScreen {
        case seeMorePopularMovies
        case seeMorePopularTvShows
    }
    
    @StateObject var viewModel = HomeViewModel()
    @State var navigationPath = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $navigationPath) {
            
            GeometryReader { geometry in
                
                ScrollView {
                    
                    VStack(spacing: 10) {
                        createHeaderView(geometry: geometry)
                            .frame(height: geometry.size.height * 0.7)
                            .padding(.horizontal, 15)
                        
                        
                        MovieHorizontalGridListView(
                            items: $viewModel.popularMovies, sectionTitle: SectionName.popularMovies,
                            showSeeAll: true,
                            seeAllClick: {
                                navigationPath.append(SeeMoreScreen.seeMorePopularMovies)
                            },
                            itemClick: { movie in
                                navigationPath.append(movie)
                            }
                        )
                        
                        TVShowHorizontalGridListView(
                            items: $viewModel.popularTVShows,
                            sectionTitle: SectionName.popularTVShows,
                            showSeeAll: true,
                            seeAllClick: {
                                navigationPath.append(SeeMoreScreen.seeMorePopularTvShows)
                            },itemClick: { tvShow in
                                navigationPath.append(tvShow)
                            }
                        )
                        
                    }
                }
                .background(.appBackGround)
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
            .navigationDestination(for: SeeMoreScreen.self, destination: { scrren in
               switch scrren {
                case .seeMorePopularMovies:
                   MovieSeeAllView(navigationPath: $navigationPath)
                case .seeMorePopularTvShows:
                   TVShowsSeeAllView(navigationPath: $navigationPath)
               }
            })
            .onChange(of: viewModel.upcomingMovies) {
                viewModel.startAutoTimer()
            }
            .onDisappear {
                viewModel.stopAutoTimer()
            }
        }
    }
    
    fileprivate func createHeaderView(geometry: GeometryProxy) -> some View {
        return ZStack {
            
            ForEach(viewModel.upcomingMovies.indices, id: \.self) { index in
                UpComingMovieItemView(movie: viewModel.upcomingMovies[index])
                    .scaleEffect(viewModel.currentIndex == index ? 1.0 : 0.9)
                    .opacity(viewModel.currentIndex == index ? 1.0 : 0.0)
                    .onTapGesture {
                        navigationPath.append(viewModel.upcomingMovies[index])
                    }
            }
            
            VStack {
                Spacer()
                
                HStack {
                    ForEach(viewModel.upcomingMovies.indices, id: \.self) { index in
                        Circle()
                            .fill(viewModel.currentIndex == index ? Color.white : Color.gray)
                            .frame(width: 10, height: 10)
                    }
                }
            }
            .padding(.bottom)
        }
        .animation(.easeInOut(duration: 0.9), value: viewModel.currentIndex)
        .simultaneousGesture(
            DragGesture()
                .onEnded { value in
                    
                    let horizontal = abs(value.translation.width)
                    let vertical = abs(value.translation.height)
                    
                    guard horizontal > vertical else {
                        return // Ignore vertical drags
                    }
                    
                    let translation = value.translation.width
                    let threshold: CGFloat = 50 // Minimum swipe distance
                    
                    viewModel.stopAutoTimer()
                    if translation > threshold {
                        // Swipe right - previous
                        withAnimation(.easeInOut(duration: 0.8)) {
                            viewModel.swipeRight()
                        }
                    } else if translation < -threshold {
                        // Swipe left - next
                        withAnimation(.easeInOut(duration: 0.8)) {
                            viewModel.swipeLeft()
                        }
                    }
                    viewModel.startAutoTimer()
                }
        )
    }
}

#Preview {
    HomeView()
}
