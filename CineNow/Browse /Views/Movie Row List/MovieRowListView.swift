//
//  MovieRowList.swift
//  CineNow
//
//  Created by tarek ahmed on 29/07/2025.
//

import SwiftUI

struct MovieRowListView: View {
    var movies: [MovieItem]
    var sectionName: SectionName
    var loadMore: () -> Void
    var itemSelected: (MovieItem) -> Void
    
    var body: some View {
        VStack {
            
            HStack {
                Text(sectionName.rawValue)
                    .font(.title)
                    .foregroundStyle(.white)
                    .bold()
                
                Spacer()
            }
            .padding(.horizontal)
            
            List {
                ForEach(Array(movies.enumerated()), id: \.element.id) { index, movie in
                    MovieItemRowView(movie: movie)
                        .frame(height: 120)
                        .frame(maxWidth: .infinity)
                        .listRowBackground(Color.appBackGround)
                        .padding(.vertical)
                        .onAppear {
                            if index == movies.count - 1 {
                                loadMore()
                            }
                        }
                        .onTapGesture {
                            itemSelected(movie)
                        }
                }
            }
            .listStyle(.grouped)
            .background(Color.appBackGround)
            .scrollContentBackground(.hidden)
            .frame(maxWidth: .infinity)
            
        }
        .background(Color.appBackGround)
    }
}

#Preview {
    MovieRowListView(movies: MovieItem.mockMovies, sectionName: .popularMovies) {
        
    } itemSelected:  { movieItem in
        
    }
}



