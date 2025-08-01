//
//  CastListView.swift
//  CineNow
//
//  Created by tarek ahmed on 29/07/2025.
//

import SwiftUI

struct CastListView: View {
    
    @Binding var items: [CastMember]
    var sectionName: SectionName
    var itemClicked: (CastMember) -> Void
    
    var gridItem = GridItem(.fixed(120))
        
    var body: some View {
        VStack {
            
            HStack {
                Text(sectionName.rawValue)
                    .font(.title)
                    .foregroundStyle(.white)
                    .bold()
                
                Spacer()
                
            }
            .padding()
            
            ScrollView(.horizontal,showsIndicators: false) {
                LazyHGrid(rows: [gridItem],spacing: 20) {
                    ForEach(items) { castMember in
                        CastMemberView(castMember: castMember)
                            .frame(width: 110, height: 200) // Square frame
                            .onTapGesture {
                                itemClicked(castMember)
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
    ScreenShotsListsView(items: .constant(MediaImage.mockImages), sectionName: .screenShots)
}



