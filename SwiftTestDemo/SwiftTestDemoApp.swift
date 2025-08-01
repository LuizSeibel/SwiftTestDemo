//
//  SwiftTestDemoApp.swift
//  SwiftTestDemo
//
//  Created by Luiz Seibel on 01/08/25.
//

import SwiftUI

@main
struct SwiftTestDemoApp: App {
    
    @State private var isLoggedIn: Bool
    
    private let authService = MockAuthService()
    private var taskRepository = UserDefaultsTaskRepository()
    
    init() {
        if CommandLine.arguments.contains("--reset-login") {
            UserDefaults.standard.removeObject(forKey: "loggedIn")
        }
        _isLoggedIn = State(initialValue: authService.isLoggedIn())
    }
    
    var body: some Scene {
        WindowGroup {
            if isLoggedIn {
                TaskListView(
                    viewModel: TaskListViewModel(
                        repository: taskRepository,
                        authService: authService),
                    isLoggedIn: $isLoggedIn
                )
            } else {
                LoginView(
                    viewModel: LoginViewModel(authService: authService),
                    isLoggedIn: $isLoggedIn)
            }
        }
    }
}
