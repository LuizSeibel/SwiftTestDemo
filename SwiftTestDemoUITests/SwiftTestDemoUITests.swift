//
//  SwiftTestDemoUITests.swift
//  SwiftTestDemoUITests
//
//  Created by Luiz Seibel on 01/08/25.
//

import XCTest

final class SwiftTestDemoUITests: XCTestCase {
    

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func test_loginWithValidCredentials_shouldNavigateToTaskList() throws {
        let app = XCUIApplication()
        app.launchArguments.append("--reset-login")
        app.launch()

        // Preencher login
        let emailField = app.textFields["emailInput"]
        XCTAssertTrue(emailField.waitForExistence(timeout: 2))
        emailField.tap()
        emailField.typeText("test@test.com")

        let passwordField = app.secureTextFields["passwordInput"]
        XCTAssertTrue(passwordField.exists)
        passwordField.tap()
        passwordField.typeText("123456")

        app.buttons["loginButton"].tap()

        // Verifica se navegou para tela de tarefas
        XCTAssertTrue(app.navigationBars["My Tasks"].waitForExistence(timeout: 2))
    }

    @MainActor
    func test_addTask_shouldAppearInList() throws {
        let app = XCUIApplication()
        app.launchArguments.append("--reset-login")
        app.launch()

        // Login
        app.textFields["emailInput"].tap()
        app.textFields["emailInput"].typeText("test@test.com")
        app.secureTextFields["passwordInput"].tap()
        app.secureTextFields["passwordInput"].typeText("123456")
        app.buttons["loginButton"].tap()

        // Adiciona tarefa
        let taskInput = app.textFields["taskInput"]
        XCTAssertTrue(taskInput.waitForExistence(timeout: 2))
        taskInput.tap()
        taskInput.typeText("Ler Swift\n")

        // Verifica se tarefa aparece
        XCTAssertTrue(app.staticTexts["Ler Swift"].waitForExistence(timeout: 2))
    }

    @MainActor
    func test_logout_shouldReturnToLoginScreen() throws {
        let app = XCUIApplication()
        app.launchArguments.append("--reset-login")
        app.launch()

        // Login
        app.textFields["emailInput"].tap()
        app.textFields["emailInput"].typeText("test@test.com")
        app.secureTextFields["passwordInput"].tap()
        app.secureTextFields["passwordInput"].typeText("123456")
        app.buttons["loginButton"].tap()

        // Logout
        let logoutButton = app.buttons["logoutButton"]
        XCTAssertTrue(logoutButton.waitForExistence(timeout: 2))
        logoutButton.tap()

        // Verifica se voltou para tela de login
        XCTAssertTrue(app.textFields["emailInput"].waitForExistence(timeout: 2))
    }
}

