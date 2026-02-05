//
//  TaskList.swift
//  Projekt
//
//  Created by OSX on 30/05/2025.
//

import SwiftUI
import CoreData

struct TaskList: View {
    var categories: FetchedResults<TaskCategory>
    var tasks: [Task]
    var viewContext: NSManagedObjectContext
    var showEmpty: Bool = true
    
    var body: some View {
        if tasks.isEmpty {
            Text("Brak zadań")
        }
        else {
            List {
                ForEach(categories) { category in
                    if !tasks.filter({ $0.toCategory == category }).isEmpty {
                        CategoryTaskList(category: category, tasks: tasks, viewContext: viewContext)
                    }
                }
                if !tasks.filter({ $0.toCategory == nil }).isEmpty {
                    CategoryTaskList(category: nil, tasks: tasks, viewContext: viewContext)
                }
                if showEmpty {
                    ForEach(categories) { category in
                        if tasks.filter({ $0.toCategory == category }).isEmpty {
                            CategoryTaskList(category: category, tasks: tasks, viewContext: viewContext)
                        }
                    }
                }
            }
        }
    }
}
