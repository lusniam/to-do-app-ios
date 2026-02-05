//
//  AddEditTaskView.swift
//  Projekt
//
//  Created by OSX on 17/05/2025.
//

import SwiftUI
import CoreData

struct AddEditTaskView: View {
    @Environment(\.managedObjectContext) private var viewContext
    
    @State private var title: String
    @State private var dueDate: Date
    @State private var selectedCategory: TaskCategory?
    @State private var showValidationError = false
    @State private var isDone: Bool
    
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \TaskCategory.name, ascending: true)],
        animation: .default)
    private var categories: FetchedResults<TaskCategory>
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Task.order, ascending: true)],
        animation: .default)
    private var tasks: FetchedResults<Task>
    
    var task: Task?
    init(task: Task? = nil) {
        self.task = task
        title = task?.title ?? ""
        dueDate = task?.dueDate ?? Date()
        selectedCategory = task?.toCategory
        isDone = task?.isDone ?? false
    }
    
    var body: some View {
        Form {
            TextField("Nazwa", text: $title)
            DatePicker("Data wykonania", selection: $dueDate, displayedComponents: .date)
            Toggle("Wykonane", isOn: task == nil ? .constant(false) : $isDone)
            Picker("Kategoria", selection: $selectedCategory) {
                Text("Nieprzypisane").tag(nil as TaskCategory?)
                ForEach(categories) { category in
                    Text(category.name ?? "").tag(category as TaskCategory?)
                }
            }
            NavigationLink(destination: CategoryManagerView()) {
                Text("Zarządzaj kategoriami")
            }
        }
        .navigationTitle(task == nil ? "Dodaj zadanie" : "Edytuj zadanie")
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Zapisz") {
                    if title.isEmpty {
                        showValidationError = true
                    } else {
                        var currentTask: Task
                        if task == nil {
                            currentTask = Task(context: viewContext)
                        }
                        else {
                            currentTask = task!
                        }
                        currentTask.title = title
                        currentTask.dueDate = dueDate
                        currentTask.toCategory = selectedCategory
                        currentTask.isDone = isDone
                        currentTask.order = Int16(selectedCategory == nil ? tasks.filter({ $0.toCategory == nil }).count : selectedCategory!.tasksArray.count )
                        try? viewContext.save()
                    }
                }
            }
        }
        .alert("Tytuł jest wymagany", isPresented: $showValidationError) {
            Button("OK", role: .cancel) {
                showValidationError = false
            }
        }
    }
}
