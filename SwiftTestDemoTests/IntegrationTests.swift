//
//  IntegrationTests.swift
//  SwiftTestDemoTests
//
//  Created by Luiz Seibel on 01/08/25.
//

import XCTest
@testable import SwiftTestDemo

final class IntegrationTests: XCTestCase {

    func test_successfulLogin_shouldSetIsLoggedInTrue() {
        // Simula um login bem-sucedido com LoginViewModel e MockAuthService
        let auth = MockAuthService()
        let viewModel = LoginViewModel(authService: auth)
        var isLoggedIn = false

        viewModel.email = "test@test.com"
        viewModel.password = "123456"

        let success = viewModel.login()
        if success {
            isLoggedIn = true
        }

        XCTAssertTrue(success)
        XCTAssertTrue(isLoggedIn)
    }

    func test_addTask_shouldBePersistedAndReloaded() {
        // Usa o repositório real (UserDefaults) para testar persistência entre sessões
        let repo = UserDefaultsTaskRepository()
        let auth = MockAuthService()

        // Criação inicial do ViewModel e adição da tarefa
        var viewModel = TaskListViewModel(repository: repo, authService: auth)
        viewModel.addTask(title: "Persistir")

        // Nova instância para simular nova sessão
        viewModel = TaskListViewModel(repository: repo, authService: auth)

        XCTAssertTrue(viewModel.tasks.contains { $0.title == "Persistir" })
    }

    func test_logout_shouldClearTasksAndLoginState() {
        let repo = InMemoryTaskRepository()
        let auth = MockAuthService()
        let viewModel = TaskListViewModel(repository: repo, authService: auth)

        viewModel.addTask(title: "Limpar")
        viewModel.logout()

        XCTAssertTrue(viewModel.tasks.isEmpty)
        XCTAssertFalse(auth.isLoggedIn())
    }
}

