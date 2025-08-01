//
//  MovieSeeAllView.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import SwiftUI

struct MovieSeeAllView: View {
    
    @StateObject var viewModel = MovieSeeAllViewModel()
    @Binding var navigationPath : NavigationPath
    
    var body: some View {
        MovieVerticalGridListView(
            items: viewModel.movies,
            sectionTitle: .popularMovies,
            itemClick: { movieItem in
                navigationPath.append(movieItem)
            }) {
                Task {
                    await viewModel.loadMoreMovies()
                }
            }
    }
}

#Preview {
    MovieSeeAllView(navigationPath: .constant(NavigationPath()))
}
