//
//  UserDefaultsManager.swift
//  CineNow
//
//  Created by tarek ahmed on 21/07/2025.
//

import Foundation

final class UserDefaultsManager {
    
    enum Keys: String {
        case sessionId = "session_id"
        case authenticationState = "authentication_state"
    }
    
    private let defaults = UserDefaults.standard
    

    func set<T>(_ value: T, forKey key: Keys) {
        defaults.set(value, forKey: key.rawValue)
    }

    func get<T>(_ type: T.Type, forKey key: Keys) -> T? {
        return defaults.object(forKey: key.rawValue) as? T
    }

    func remove(forKey key: Keys) {
        defaults.removeObject(forKey: key.rawValue)
    }

    func contains(_ key: Keys) -> Bool {
        return defaults.object(forKey: key.rawValue) != nil
    }

    func clearAll() {
        for key in defaults.dictionaryRepresentation().keys {
            defaults.removeObject(forKey: key)
        }
    }
}
