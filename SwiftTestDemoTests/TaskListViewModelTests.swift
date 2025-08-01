//
//  TaskListViewModelTests.swift
//  SwiftTestDemoTests
//
//  Created by Luiz Seibel on 01/08/25.
//

import XCTest
@testable import SwiftTestDemo

final class InMemoryTaskRepository: TaskRepository {
    func saveTask(_ tasks: [SwiftTestDemo.TaskItem]) {
        storedTasks = tasks
    }
    
    var storedTasks: [TaskItem] = []

    func fetchTasks() -> [TaskItem] {
        storedTasks
    }
}

final class SpyTaskRepository: TaskRepository {
    var didSave = false
    func fetchTasks() -> [TaskItem] { [] }
    func saveTask(_ tasks: [SwiftTestDemo.TaskItem]) {
        didSave = true
    }
}

final class TaskListViewModelTests: XCTestCase {
    var viewModel: TaskListViewModel!
    var repository: InMemoryTaskRepository!

    override func setUpWithError() throws {
        repository = InMemoryTaskRepository()
        let auth = MockAuthService()
        viewModel = TaskListViewModel(repository: repository, authService: auth)
    }

    override func tearDownWithError() throws {
        viewModel = nil
        repository = nil
    }

    func test_addTask_shouldIncreaseCount() {
        viewModel.addTask(title: "Buy Bread")

        XCTAssertEqual(repository.storedTasks.count, 1)
        XCTAssertEqual(viewModel.tasks.first?.title, "Buy Bread")
    }

    func test_addEmptyTitle_shouldNotAddTask() {
        viewModel.addTask(title: "")
        viewModel.addTask(title: "   ")
        XCTAssertEqual(viewModel.tasks.count, 0)
    }

    func test_toggle_shouldFlipIsDone() {
        let task = TaskItem(title: "Ler um livro")
        viewModel.tasks = [task]

        viewModel.toggle(task)

        XCTAssertTrue(viewModel.tasks[0].isCompleted)
    }

    func test_delete_shouldRemoveTask() {
        viewModel.tasks = [TaskItem(title: "Tarefa 1"), TaskItem(title: "Tarefa 2")]
        viewModel.delete(at: IndexSet(integer: 0))

        XCTAssertEqual(viewModel.tasks.count, 1)
        XCTAssertEqual(viewModel.tasks.first?.title, "Tarefa 2")
    }

    func test_logout_shouldClearTasks() {
        viewModel.tasks = [TaskItem(title: "Persistir logout")]

        viewModel.logout()

        XCTAssertTrue(viewModel.tasks.isEmpty)
    }

    func test_addTask_shouldCallSaveTasks() {
        let spyRepo = SpyTaskRepository()
        let viewModel = TaskListViewModel(repository: spyRepo, authService: MockAuthService())

        viewModel.addTask(title: "Teste")

        XCTAssertTrue(spyRepo.didSave)
    }
    
    func testPerformance_loadManyTasks() throws {
        let startTime = CFAbsoluteTimeGetCurrent()

        let repo = InMemoryTaskRepository()
        let auth = MockAuthService()
        let vm = TaskListViewModel(repository: repo, authService: auth)

        for i in 0..<1000 {
            vm.addTask(title: "Task \(i)")
        }

        let duration = CFAbsoluteTimeGetCurrent() - startTime

        XCTAssertLessThan(duration, 0.5, "A operação está mais lenta do que o esperado.")
    }
}
