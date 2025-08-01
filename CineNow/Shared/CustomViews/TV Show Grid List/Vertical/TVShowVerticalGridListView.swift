//
//  TVShowVerticalGridListView.swift
//  CineNow
//
//  Created by tarek ahmed on 30/07/2025.
//

import SwiftUI

struct TVShowVerticalGridListView: View {
    @Binding var items: [TVShowItem]
    var gridItem = GridItem(.fixed(200))
    var sectionTitle: SectionName
    var itemClick : (TVShowItem) -> Void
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
                    ForEach(items) { tvShow in
                        TVShowtemVerticalGridView(tvShow: tvShow)
                            .frame(width: 150,height: 350)
                            .onTapGesture {
                                itemClick(tvShow)
                            }
                            .onAppear {
                                if items.last == tvShow {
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
    TVShowVerticalGridListView(items: .constant(TVShowItem.mockData), sectionTitle: SectionName.popularMovies,itemClick: {_ in })
}






