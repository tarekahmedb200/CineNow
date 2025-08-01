//
//  SimpleVideoPlayerView.swift
//  CineNow
//
//  Created by tarek ahmed on 27/07/2025.
//

import SwiftUI
import Kingfisher

// MARK: - Simple Video Player View
struct SimpleVideoPlayerView: View {
    let video: Video
    @State private var showingFullscreen = false
    
    var body: some View {
        Button(action: {
            showingFullscreen = true
        }) {
            ZStack {
                // Thumbnail
                KFImage(video.youTubeThumbnailURL)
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
                   
                
                
                // Play button
                Circle()
                    .fill(Color.black.opacity(0.7))
                    .frame(width: 50, height: 50)
                    .overlay(
                        Image(systemName: "play.fill")
                            .font(.title3)
                            .foregroundColor(.white)
                            .offset(x: 2)
                    )
            }
        }
        .fullScreenCover(isPresented: $showingFullscreen) {
            FullScreenVideoPlayer(video: video)
        }
    }
}
