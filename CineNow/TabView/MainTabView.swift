//
//  MainTabView.swift
//  CineNow
//
//  Created by tarek ahmed on 21/07/2025.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Image(systemName: "house")
                    Text("Home")
                }
            
            BrowseView()
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Browse")
                }
            
            NewsListView()
                .tabItem {
                    Image(systemName: "newspaper")
                    Text("News")
                }
            
            MoreView()
                .tabItem {
                    Image(systemName: "ellipsis")
                    Text("More")
                }
        }
    }
}


#Preview {
    MainTabView()
}
