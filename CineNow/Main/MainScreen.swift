//
//  MainScreen.swift
//  CineNow
//
//  Created by tarek ahmed on 01/08/2025.
//

import SwiftUI

struct MainScreen: View {
    @StateObject var authManager = AuthenticationManager()

    var body: some View {
        ZStack {
            if authManager.state == .loggedIn {
                MainTabView()
                    .environmentObject(authManager)
                    .transition(.move(edge: .trailing))
            } else {
                LoginView()
                    .environmentObject(authManager)
                    .transition(.move(edge: .leading))
            }
        }
        .animation(.easeInOut(duration: 0.4), value: authManager.state)
    }
}

#Preview {
    MainScreen()
}

