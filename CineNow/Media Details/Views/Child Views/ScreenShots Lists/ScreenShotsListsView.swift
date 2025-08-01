//
//  ScreenShotsListsView.swift
//  CineNow
//
//  Created by tarek ahmed on 28/07/2025.
//

import SwiftUI


struct ScreenShotsListsView: View {
    
    @Binding var items: [MediaImage]
    @State var isSelected: Bool = false
    @State var selectedIndex: Int? = nil
    
    var gridItem = GridItem(.fixed(120))
    
    var sectionName: SectionName
    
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
                    ForEach(Array(items.enumerated()), id: \.offset) { index,image in
                        ScreenShotItemView(image: image)
                            .clipShape(RoundedRectangle(cornerSize: .init(width: 5, height: 5)))
                            .frame(width: 300, height: 200) // Square frame
                            .onTapGesture {
                                selectedIndex = index
                                isSelected = true
                            }
                    }
                }
            }
            
        }
        .fullScreenCover(isPresented: $isSelected) {
            if let selectedIndex = selectedIndex {
                FullScreenImageView(screenshots: items, selectedIndex: .constant(selectedIndex))
            }
            
        }
        .padding(.vertical)
        .padding(.horizontal, 10)
    }
}

#Preview {
    ScreenShotsListsView(items: .constant(MediaImage.mockImages), sectionName: .screenShots)
}



