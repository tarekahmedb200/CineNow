//
//  CineNowApp.swift
//  CineNow
//
//  Created by tarek ahmed on 16/07/2025.
//

import SwiftUI

@main
struct CineNowApp: App {
    
    
    init() {
        
        UISearchBar.appearance().overrideUserInterfaceStyle = .dark
        
        
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(named: "appBackGround")
        appearance.titleTextAttributes = [.foregroundColor: UIColor.white]
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor.white]
        
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some Scene {
        WindowGroup {
            MainScreen()
        }
    }
}
