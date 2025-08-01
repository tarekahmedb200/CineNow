//
//  FullScreenImageView.swift
//  CineNow
//
//  Created by tarek ahmed on 28/07/2025.
//

import SwiftUI
import Kingfisher

struct FullScreenImageView: View {
    let screenshots: [MediaImage]
    @Binding var selectedIndex: Int
    @Environment(\.dismiss) var dimiss
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            TabView(selection: $selectedIndex) {
                ForEach(Array(screenshots.enumerated()), id: \.offset) { index, movieImage in
                    
                    if let posterURL = movieImage.getPosterURL(with: .original) {
                        KFImage(posterURL)
                            .placeholder {
                                Rectangle()
                                    .foregroundColor(.gray.opacity(0.3))
                                    .overlay {
                                        Image(systemName: "photo")
                                            .foregroundColor(.gray)
                                    }
                            }
                            .resizable()
                            .clipped()
                            .tag(index)
                    }
                    
                }
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
            
            VStack {
                HStack {
                    Button("Done") {
                        dimiss()
                    }
                    .foregroundColor(.white)
                    .padding()
                    
                    Spacer()
                }
                
                Spacer()
            }
        }
    }
}

#Preview {
    FullScreenImageView(screenshots: MediaImage.mockImages, selectedIndex: .constant(0))
}
