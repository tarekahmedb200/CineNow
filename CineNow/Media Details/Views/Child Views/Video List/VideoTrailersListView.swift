//
//  VideoTrailersListView.swift
//  CineNow
//
//  Created by tarek ahmed on 27/07/2025.
//

import SwiftUI

struct VideoTrailersListView: View {
    
    @Binding var items: [Video]
    var gridItem = GridItem(.fixed(120))
    var sectionTitle: String
    
    var body: some View {
        VStack {
            
            HStack {
                Text(sectionTitle)
                    .font(.title)
                    .foregroundStyle(.white)
                    .bold()
                
                Spacer()
                
            }
            .padding()
            
            ScrollView(.horizontal,showsIndicators: false) {
                LazyHGrid(rows: [gridItem],spacing: 20) {
                    ForEach(items) { video in
                        SimpleVideoPlayerView(video: video)
                            .clipShape(RoundedRectangle(cornerSize: .init(width: 10, height: 10)))
                            .frame(width: 200, height: 120) // Square frame
                    }
                }
            }
            
        }
        .padding(.vertical)
        .padding(.horizontal, 10)
    }
}

#Preview {
    VideoTrailersListView(items: .constant(Video.mockVideos), sectionTitle: SectionName.trailers.rawValue)
}


