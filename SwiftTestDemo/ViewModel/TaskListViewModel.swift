//
//  TaskListViewModel.swift
//  SwiftTestDemo
//
//  Created by Luiz Seibel on 01/08/25.
//

import Foundation

@Observable
final class TaskListViewModel {
    var tasks: [TaskItem] = []
    private var repository: TaskRepository
    private var authService: AuthService
    
    init(repository: TaskRepository, authService: AuthService) {
        self.repository = repository
        self.authService = authService
        self.tasks = repository.fetchTasks()
    }
}

extension TaskListViewModel {
    
    // MARK: Task CRUD
    func addTask(title: String) {
        guard !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        
        let newTask = TaskItem(title: title)
        tasks.append(newTask)
        save()
    }
    
    func delete(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
        save()
    }
    
    private func save() {
        repository.saveTask(tasks)
    }
    
    // MARK: Task Manager
    func toggle(_ task: TaskItem){
        if let i = tasks.firstIndex(of: task) {
            tasks[i].isCompleted.toggle()
            save()
        }
    }
    
    // MARK: Login/Logout
    func logout() {
        authService.logout()
        tasks = []
        save()
    }
}

