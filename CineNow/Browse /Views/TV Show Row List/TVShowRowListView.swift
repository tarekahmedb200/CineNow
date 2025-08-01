//
//  TVShowRowListView.swift
//  CineNow
//
//  Created by tarek ahmed on 29/07/2025.
//

import SwiftUI

struct TVShowRowListView: View {
    
    var tvShows: [TVShowItem]
    var sectionName: SectionName
    var loadMore: () -> Void
    var itemSelected: (TVShowItem) -> Void
    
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
                ForEach(Array(tvShows.enumerated()), id: \.element.id) { index, tvShow in
                    TVShowItemRowView(tvShow: tvShow)
                        .frame(height: 120)
                        .frame(maxWidth: .infinity)
                        .listRowBackground(Color.appBackGround)
                        .padding(.vertical)
                        .onAppear {
                            if index == tvShows.count - 1 {
                                loadMore()
                            }
                        }
                        .onTapGesture {
                            itemSelected(tvShow)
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
    TVShowRowListView(tvShows: TVShowItem.mockData, sectionName: .results) {
        
    } itemSelected:  { tvShowItem in
        
    }
}


