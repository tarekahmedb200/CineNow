//
//  LoginViewModel.swift
//  CineNow
//
//  Created by tarek ahmed on 16/07/2025.
//

import Foundation

@MainActor
class LoginViewModel : ObservableObject {
    @Published var userName : String = ""
    @Published var password : String = ""
   
    @Published var isLoading : Bool = false
    
    @Published var showAlert : Bool = false
    @Published var errorMessage : String = "" {
        didSet {
            if !errorMessage.isEmpty {
                self.showAlert = true
            }
        }
    }

    private var authRepository : AuthRepository
    
    init() {
        authRepository = AuthRepository()
    }
    
    func login() async  -> Bool {
       do {
            isLoading = true
            if try await authRepository.login(userName: userName, password: password) {
              isLoading = false
              return true
            }else {
              isLoading = false
              return false
            }
        } catch {
            print(error)
            print(errorMessage)
            self.errorMessage = error.localizedDescription
            isLoading = false
            return false
        }
    }
}
