//
//  Colors.swift
//  CineNow
//
//  Created by tarek ahmed on 20/07/2025.
//

import Foundation
import SwiftUI



enum AppColorGradient {
    case mainComponent
    case appBackGround

    var gradient: LinearGradient {
        switch self {
        case .mainComponent:
            return LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.4, green: 0.1, blue: 0),     // Very dark red-orange
                    Color(red: 1.0, green: 0.3, blue: 0.1),   // Vivid red-orange
                    Color(red: 1.0, green: 0.5, blue: 0.2)    // Bright red-orange
                ]),
                startPoint: .leading,
                endPoint: .trailing
            )
        case .appBackGround:
            return LinearGradient(colors: [Color(red: 20/255, green: 22/255, blue: 25/255),Color(red: 30/255, green: 32/255, blue: 35/255)], startPoint: .topLeading, endPoint: .bottomTrailing)
        }
    }
}

