//
//  AuthRepository.swift
//  CineNow
//
//  Created by tarek ahmed on 20/07/2025.
//

import Foundation

class AuthRepository {
    
    private var tmdbManager: TMDBManager
    private var userDefaultsManager: UserDefaultsManager
    
    init() {
        tmdbManager = TMDBManager()
        userDefaultsManager = UserDefaultsManager()
    }
}


extension AuthRepository {
    
    func isUserLogged() -> Bool {
        guard let _ = userDefaultsManager.get(String.self, forKey: .sessionId) else {
            return false
        }
        
        return true
    }
    
    func signOut() async throws -> Bool {
        
        if let sessionID = userDefaultsManager.get(String.self, forKey: .sessionId) {
            let deleteSessionRequestEntity = DeleteSessionRequestEntity(sessionId: sessionID)
            
            let deleteSessionResponseEntity = try await tmdbManager.initRequest(with: DeleteSessionRequest.deleteSession(deleteSessionRequestEntity), type: DeleteSessionResponseEntity.self)
            
            if deleteSessionResponseEntity.success {
                userDefaultsManager.remove(forKey: .sessionId)
            }
            
            return deleteSessionResponseEntity.success
        } else {
            return false
        }
    }
    
    func login(userName: String, password: String) async throws -> Bool {
        //get Token
        let getTokenResponseEntity = try await tmdbManager.initRequest(with: GetTokenRequest.getToken, type: GetTokenResponseEntity.self)
        print("created Token")
        //Validate Login
        let createValidateLoginRequestEntity = CreateValidateLoginRequestEntity(userName:userName , password: password, requestToken: getTokenResponseEntity.requestToken)
        let createValidateLoginResponseEntity = try await tmdbManager.initRequest(with: CreateValidateLoginRequest.createSession(createValidateLoginRequestEntity), type: CreateValidateLoginResponseEntity.self)
        print("created ValidateLogin")
        
        //Create Session
        let createSessionRequestEntity = CreateSessionRequestEntity(requestToken: createValidateLoginResponseEntity.requestToken)
        let createSessionResponseEntity = try await tmdbManager.initRequest(with: CreateSessionRequest.createSession(createSessionRequestEntity), type: CreateSessionResponseEntity.self)
        print("created session")
    
        userDefaultsManager.set(createSessionResponseEntity.sessionID, forKey: .sessionId)
        print("session -> \(createSessionResponseEntity.sessionID)")
        
        return createSessionResponseEntity.success
    }
}
