//
//  FullScreenVideoPlayer.swift
//  CineNow
//
//  Created by tarek ahmed on 27/07/2025.
//

import SwiftUI

// MARK: - Full Screen Video Player
struct FullScreenVideoPlayer: View {
    let video: Video
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            YouTubePlayerView(videoKey: video.key)
                .ignoresSafeArea()
            
            // Close button
            VStack {
                HStack {
                    Spacer()
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title2)
                            .foregroundColor(.white)
                            .background(Color.black.opacity(0.6))
                            .clipShape(Circle())
                    }
                    .padding()
                }
                Spacer()
            }
        }
    }
}
