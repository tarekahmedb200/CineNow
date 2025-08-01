//
//  TVShowsSeeAllView.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import SwiftUI

struct TVShowsSeeAllView: View {
    
    @StateObject var viewModel = TVShowsSeeAllViewModel()
    @Binding var navigationPath : NavigationPath
    
    var body: some View {
        TVShowVerticalGridListView(
            items: $viewModel.tvShows,
            sectionTitle: .popularTVShows,
            itemClick: { tvShowItem in
                navigationPath.append(tvShowItem)
            }) {
                Task {
                    await viewModel.loadMoreTVShows()
                }
            }
    }
}

#Preview {
    TVShowsSeeAllView(navigationPath: .constant(NavigationPath()))
}
