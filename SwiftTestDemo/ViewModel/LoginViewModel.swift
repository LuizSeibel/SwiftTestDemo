//
//  LoginViewModel.swift
//  SwiftTestDemo
//
//  Created by Luiz Seibel on 01/08/25.
//

import Foundation

@Observable
final class LoginViewModel {
    var email: String = ""
    var password: String = ""
    var errorMessage: String?
    
    private let authService: AuthService
    
    init(authService: AuthService) {
        self.authService = authService
    }
}

extension LoginViewModel {
    func login() -> Bool{
        let success = authService.login(email: email, password: password)
        if !success {
            errorMessage = "Email ou senha incorretos"
        }
        return success
    }
}
