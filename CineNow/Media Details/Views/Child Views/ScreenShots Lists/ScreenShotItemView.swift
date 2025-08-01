//
//  ScreenShotItemView.swift
//  CineNow
//
//  Created by tarek ahmed on 28/07/2025.
//

import SwiftUI
import Kingfisher

// MARK: - Simple Video Player View
struct ScreenShotItemView: View {
    let image: MediaImage
    
    var body: some View {
        ZStack {
            if let posterURL = image.getPosterURL(with: .w500) {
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
            }
        }
    }
}
