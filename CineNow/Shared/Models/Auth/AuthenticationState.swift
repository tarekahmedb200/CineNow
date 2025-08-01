//
//  AuthenticationState.swift
//  CineNow
//
//  Created by tarek ahmed on 01/08/2025.
//

import Foundation
import SwiftUI


class AuthenticationManager: ObservableObject {
    
    enum AuthenticationState : String {
        case loggedIn
        case loggedOut
    }
    
    @Published var state: AuthenticationState = .loggedOut
    
    init() {
        self.state = AuthRepository().isUserLogged() ? .loggedIn : .loggedOut
    }
    
}





