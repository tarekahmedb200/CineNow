//
//  MoreView.swift
//  CineNow
//
//  Created by tarek ahmed on 31/07/2025.
//

import SwiftUI
import Kingfisher

struct MoreView: View {
    
    enum MoreViewScreens {
        case watchlist
        case favorites
    }
    
    @StateObject var viewModel = MoreViewModel()
    @State private var navigationPath = NavigationPath()
    @EnvironmentObject var authManager: AuthenticationManager
    
    var body: some View {
        NavigationStack(path: $navigationPath) {
            ScrollView {
                VStack(spacing: 30) {
                    createProfileHeader()
                    
                    createMediaSummarySection()
                    
                    Spacer(minLength: 30)
                    
                    createSignOutButton()
                }
                .padding(.vertical)
            }
            .navigationDestination(for: MoreViewScreens.self, destination: { screen in
                switch screen {
                case .watchlist:
                    WatchListView(navigationPath: $navigationPath)
                case .favorites:
                    FavouriteView(navigationPath: $navigationPath)
                }
            })
    
            .background(Color.appBackGround.edgesIgnoringSafeArea(.all))
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    @ViewBuilder
    private func createProfileHeader() -> some View {
        VStack(spacing: 16) {
            createUserProfileImage()
                .shadow(color: .black.opacity(0.3), radius: 8, y: 5)
            
            VStack(spacing: 4) {
                Text(viewModel.userProfile?.name ?? "Loading...")
                    .font(.system(.title, design: .rounded, weight: .bold))
                    .foregroundColor(.white)
                
                Text("@\(viewModel.userProfile?.username ?? "...")")
                    .font(.headline)
                    .foregroundColor(.gray)
            }
        }
        .padding(.top)
    }
    
    @ViewBuilder
    private func createUserProfileImage() -> some View {
        // Removed the ZStack with the glowing effect as requested
        if let imageURL = viewModel.userProfile?.getPosterURL(with: .original) {
            KFImage(imageURL)
                .resizable()
                .placeholder { defaultImagePlaceholder() }
                .aspectRatio(contentMode: .fill)
                .frame(width: 150, height: 150)
                .clipShape(Circle())
                .overlay(Circle().stroke(Color.white, lineWidth: 4))
        } else {
            defaultImagePlaceholder()
                .frame(width: 150, height: 150)
                .clipShape(Circle())
                .overlay(Circle().stroke(Color.white, lineWidth: 4))
        }
    }
    
    @ViewBuilder
    private func defaultImagePlaceholder() -> some View {
        Circle()
            .fill(Color.mainComponent)
            .overlay(
                Image(systemName: "person.fill")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .foregroundColor(.gray)
                    .padding(35)
            )
    }
    
    @ViewBuilder
    private func createMediaSummarySection() -> some View {
        HStack(spacing: 20) {
            mediaSummaryCard(
                icon: "heart.fill",
                label: "Favorites",
                movieCount: viewModel.favoriteMoviesCount,
                tvShowCount: viewModel.favoriteTVShowsCount
            )
            .onTapGesture {
                navigationPath.append(MoreViewScreens.favorites)
            }
            
            mediaSummaryCard(
                icon: "bookmark.fill",
                label: "Watchlist",
                movieCount: viewModel.watchListMoviesCount,
                tvShowCount: viewModel.watchListTVShowsCount
            )
            .onTapGesture {
                navigationPath.append(MoreViewScreens.watchlist)
            }
        }
        .padding(.horizontal)
    }

    @ViewBuilder
    private func mediaSummaryCard(icon: String, label: String, movieCount: Int, tvShowCount: Int) -> some View {
        VStack(alignment: .leading, spacing: 15) {
            Image(systemName: icon)
                .font(.title)
                .foregroundColor(.blue) // Using a standard accent color
            
            Text(label)
                .font(.headline)
                .foregroundColor(.white)
            
            Divider().background(Color.gray.opacity(0.5))

            HStack {
                VStack(alignment: .leading) {
                    Text("\(movieCount)")
                        .font(.title2.weight(.bold))
                        .animation(.easeInOut(duration: 1), value: movieCount)
                    Text("Movies")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                Spacer()
                VStack(alignment: .leading) {
                    Text("\(tvShowCount)")
                        .font(.title2.weight(.bold))
                        .animation(.easeInOut(duration: 1), value: tvShowCount)
                    Text("TV Shows")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
            .foregroundColor(.white)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.mainComponent)
        .cornerRadius(20)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.black.opacity(0.2), lineWidth: 1)
        )
    }

    @ViewBuilder
    private func createSignOutButton() -> some View {
        Button(action: {
            Task {
                if await viewModel.signOut() {
                    authManager.state = .loggedOut
                }
            }
        }) {
            HStack {
                Spacer()
                Image(systemName: "rectangle.portrait.and.arrow.right")
                Text("Sign Out")
                    .fontWeight(.bold)
                Spacer()
            }
            .foregroundColor(.white)
            .padding()
            .background(Color.red) // Destructive actions are typically red
            .cornerRadius(15)
        }
        .padding(.horizontal)
    }
}

#Preview {
    MoreView()
}
