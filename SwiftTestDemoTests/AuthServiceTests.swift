//
//  AuthServiceTests.swift
//  SwiftTestDemoTests
//
//  Created by Luiz Seibel on 01/08/25.
//

import XCTest
@testable import SwiftTestDemo

final class AuthServiceTests: XCTestCase {
    var auth: MockAuthService!

    override func setUpWithError() throws {
        auth = MockAuthService()
    }

    override func tearDownWithError() throws {
        auth = nil
    }

    func test_loginWithCorrectCredentials_shouldReturnTrue() {
        let result = auth.login(email: "test@test.com", password: "123456")
        XCTAssertTrue(result)
    }

    func test_loginWithWrongCredentials_shouldReturnFalse() {
        let result = auth.login(email: "x@x.com", password: "errado")
        XCTAssertFalse(result)
    }

    func test_logout_shouldClearLoggedInFlag() {
        _ = auth.login(email: "test@test.com", password: "123456")
        auth.logout()
        XCTAssertFalse(auth.isLoggedIn())
    }

}
