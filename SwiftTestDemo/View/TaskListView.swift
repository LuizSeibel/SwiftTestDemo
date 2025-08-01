//
//  TaskListView.swift
//  SwiftTestDemo
//
//  Created by Luiz Seibel on 01/08/25.
//

import SwiftUI

struct TaskListView: View {
    @State var viewModel: TaskListViewModel
    @Binding var isLoggedIn: Bool
    @State private var newTask: String = ""
    
    var body: some View {
        NavigationView {
            List {
                ForEach(viewModel.tasks) { task in
                    HStack{
                        Text(task.title)
                        Spacer()
                        Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                            .onTapGesture { viewModel.toggle(task) }
                    }
                }
                .onDelete(perform: viewModel.delete)
            }
            .navigationBarTitle("My Tasks")
            
            .safeAreaInset(edge: .bottom) {
                HStack{
                    TextField("New Task", text: $newTask)
                        .textFieldStyle(.roundedBorder)
                        .accessibilityIdentifier("taskInput")
                        .submitLabel(.done)
                        .onSubmit {
                            viewModel.addTask(title: newTask)
                            newTask = ""
                        }
                }
                .padding()
                .background(.ultraThinMaterial)
            }
            
            .toolbar{
                ToolbarItem(placement: .navigationBarLeading){
                    Button("Logout"){
                        viewModel.logout()
                        isLoggedIn = false
                    }
                    .accessibilityIdentifier("logoutButton")
                }
            }
            
        }
    }
}

#Preview {
    let auth = MockAuthService()
    let repo = UserDefaultsTaskRepository()
    TaskListView(viewModel: TaskListViewModel(repository: repo, authService: auth), isLoggedIn: .constant(true))
}
