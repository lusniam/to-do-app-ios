//
//  CategoryTaskList.swift
//  Projekt
//
//  Created by OSX on 28/05/2025.
//

import SwiftUI
import CoreData

struct CategoryTaskList: View {
    var category: TaskCategory?
    var tasks: [Task]
    var viewContext: NSManagedObjectContext
    

    var body: some View {
        Section(header: Text(category?.name ?? "Nieprzypisane")) {
            if tasks.filter({ $0.toCategory == category }).isEmpty {
                Text("Brak zadań w tej kategorii")
                    .foregroundColor(.gray)
                    .italic()
            }
            else {
                ForEach(category?.tasksArray ?? tasks.filter { $0.toCategory == nil }, id: \.self) { categoryTask in
                    if let task = tasks.first(where: { $0 == categoryTask }) {
                        TaskRow(task: task, viewContext: viewContext)
                    }
                }
                .onDelete { offsets in
                    let categoryTasks = category?.tasksArray ?? tasks.filter { $0.toCategory == category}
                    offsets.map { categoryTasks[$0] }.forEach(viewContext.delete)
                    for (index, task) in categoryTasks.enumerated() {
                        task.order = Int16(index)
                    }
                    try? viewContext.save()
                }
                .onMove { indices, newOffset in
                    var categoryTasks = category?.tasksArray ?? tasks.filter { $0.toCategory == category}
                    categoryTasks.move(fromOffsets: indices, toOffset: newOffset)
                    for (index, task) in categoryTasks.enumerated() {
                        task.order = Int16(index)
                    }
                    try? viewContext.save()
                }
            }
        }
    }
}
