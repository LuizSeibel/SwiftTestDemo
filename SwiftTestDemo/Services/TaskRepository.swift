//
//  TaskRepository.swift
//  SwiftTestDemo
//
//  Created by Luiz Seibel on 01/08/25.
//

import Foundation

protocol TaskRepository {
    func fetchTasks() -> [TaskItem]
    func saveTask(_ tasks: [TaskItem])
}

final class UserDefaultsTaskRepository {
    private let userDefaults = UserDefaults.standard
    private let key = "tasks"
}

extension UserDefaultsTaskRepository: TaskRepository {
    func fetchTasks() -> [TaskItem] {
        guard let data = userDefaults.data(forKey: key) else { return [] }
        return ( try? JSONDecoder().decode([TaskItem].self, from: data)) ?? []
    }
    
    func saveTask(_ tasks: [TaskItem]) {
        let data = try? JSONEncoder().encode(tasks)
        userDefaults.set(data, forKey: key)
    }
}
