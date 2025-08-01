//
//  TVShowHorizontalGridListView.swift
//  CineNow
//
//  Created by tarek ahmed on 30/07/2025.
//

import Foundation


import Foundation
import SwiftUI

struct TVShowHorizontalGridListView: View {
    
    @Binding var items: [TVShowItem]
    var gridItem = GridItem(.fixed(500))
    var sectionTitle: SectionName
    var showSeeAll: Bool = true
    var seeAllClick : (() -> Void)?
    var itemClick : (TVShowItem) -> Void
    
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
                    ForEach(items) { tvShow in
                        TVShowItemHorizontalGridView(tvShow: tvShow)
                            .frame(width: 250)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                            .onTapGesture {
                                itemClick(tvShow)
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
    TVShowHorizontalGridListView(items: .constant(TVShowItem.mockData), sectionTitle: SectionName.popularMovies,showSeeAll: true,seeAllClick: {},itemClick: {_ in },)
}
