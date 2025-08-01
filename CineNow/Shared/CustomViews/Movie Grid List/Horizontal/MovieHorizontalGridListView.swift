//
//  MovieHorizontalListView.swift
//  CineNow
//
//  Created by tarek ahmed on 27/07/2025.
//

import Foundation
import SwiftUI

struct MovieHorizontalGridListView: View {
    
    @Binding var items: [MovieItem]
    var gridItem = GridItem(.fixed(500))
    var sectionTitle: SectionName
    var showSeeAll: Bool
    var seeAllClick : (() -> Void)?
    var itemClick : (MovieItem) -> Void
    
    var body: some View {
        VStack {
            
            HStack {
                Text(sectionTitle.rawValue)
                    .font(.title)
                    .foregroundStyle(.white)
                    .bold()
                
                Spacer()
                
                if showSeeAll {
                    Button(action: {
                        seeAllClick?()
                    }) {
                        Text("See All")
                            .font(.title3)
                            .foregroundStyle(.orange)
                            .fontWeight(.bold)
                    }
                }
                
            }
            .padding()
            
            ScrollView(.horizontal,showsIndicators: false) {
                LazyHGrid(rows: [gridItem],spacing: 20) {
                    ForEach(items) { movie in
                        MovieItemHorizontalGridView(movie: movie)
                            .frame(width: 250)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                            .onTapGesture {
                                itemClick(movie)
                            }
                    }
                }
            }
            
        }
        .padding(.vertical)
        .padding(.horizontal, 10)
    }
}


#Preview {
    MovieHorizontalGridListView(items: .constant(MovieItem.mockMovies), sectionTitle: SectionName.popularMovies,showSeeAll: true,seeAllClick: {},itemClick: {_ in })
}
