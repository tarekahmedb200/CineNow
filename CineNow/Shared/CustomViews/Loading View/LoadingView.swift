//
//  LoadingView.swift
//  CineNow
//
//  Created by tarek ahmed on 20/07/2025.
//

import SwiftUI

struct LoadingView: View {
    var body: some View {
        ZStack {
            // Fullscreen translucent black background
            Color.black.opacity(0.4)
                .ignoresSafeArea()

            VStack(spacing: 16) {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    .scaleEffect(1.5)
                Text("Loading...")
                    .foregroundColor(.white)
                    .font(.headline)
            }
        }
        .allowsHitTesting(true) // ⛔ Disable all user interactions underneath
    }
}

#Preview {
    LoadingView()
}

