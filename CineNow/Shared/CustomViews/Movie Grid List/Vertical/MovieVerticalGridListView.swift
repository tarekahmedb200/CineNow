//
//  MovieVerticalMediaList.swift
//  CineNow
//
//  Created by tarek ahmed on 29/07/2025.
//

import SwiftUI

struct MovieVerticalGridListView: View {
    var items: [MovieItem]
    var gridItem = GridItem(.fixed(200))
    var sectionTitle: SectionName
    var itemClick : (MovieItem) -> Void
    var loadMore : (() -> Void)?
    
    var body: some View {
        VStack {
            
            HStack {
                Text(sectionTitle.rawValue)
                    .font(.title)
                    .foregroundStyle(.white)
                    .bold()
                
                Spacer()
            }
            .padding()
            
            ScrollView(showsIndicators: false) {
                LazyVGrid(columns: [gridItem,gridItem],spacing: 10) {
                    ForEach(Array(items.enumerated()), id: \.element.id) { index, movie in
                        MovieItemVerticalGridView(movie: movie)
                            .frame(width: 150,height: 350)
                            .onTapGesture {
                                itemClick(movie)
                            }
                            .onAppear {
                                if index == items.count - 1 {
                                    loadMore?()
                                }
                            }
                    }
                }
            }
        }
        .background(Color.appBackGround)
       
        .padding(.horizontal, 10)
    }
}


#Preview {
    MovieVerticalGridListView(items: MovieItem.mockMovies, sectionTitle: SectionName.popularMovies,itemClick: {_ in })
}





