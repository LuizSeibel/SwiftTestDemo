//
//  LoginView.swift
//  SwiftTestDemo
//
//  Created by Luiz Seibel on 01/08/25.
//

import SwiftUI

struct LoginView: View {
    @State var viewModel: LoginViewModel
    @Binding var isLoggedIn: Bool
    
    var body: some View {
        VStack(spacing: 16){
            Text("FocusTask")
                .font(.largeTitle)
            
            TextField("Email", text: $viewModel.email)
                .autocapitalization(.none)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .accessibilityIdentifier("emailInput")
            
            SecureField("Password", text: $viewModel.password)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .accessibilityIdentifier("passwordInput")
            
            if let error = viewModel.errorMessage {
                Text(error)
                    .foregroundColor(.red)
            }
            
            Button("Login"){
                if viewModel.login(){
                    isLoggedIn = true
                }
            }
            .accessibilityIdentifier("loginButton")
        }
        .padding()
    }
}

#Preview {
    let auth = MockAuthService()
    LoginView(viewModel: LoginViewModel(authService: auth), isLoggedIn: .constant(false))
}
