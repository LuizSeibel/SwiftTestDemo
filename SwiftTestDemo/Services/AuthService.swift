//
//  AuthService.swift
//  SwiftTestDemo
//
//  Created by Luiz Seibel on 01/08/25.
//

import Foundation

protocol AuthService {
    func login(email: String, password: String) -> Bool
    func logout()
    func isLoggedIn() -> Bool
}

final class MockAuthService {
    private let userDefaults = UserDefaults.standard
    private let validEmail = "test@test.com"
    private let validPassword = "123456"
}

extension MockAuthService: AuthService{
    func login(email: String, password: String) -> Bool {
        let success = (email == validEmail && password == validPassword)
        if success{
            userDefaults.set(true, forKey: "loggedIn")
        }
        return success
    }
    
    func logout() {
        userDefaults.set(false, forKey: "loggedIn")
    }
    
    func isLoggedIn() -> Bool {
        userDefaults.bool(forKey: "loggedIn")
    }
}
