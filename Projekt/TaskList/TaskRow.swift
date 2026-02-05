//
//  TaskRow.swift
//  Projekt
//
//  Created by OSX on 28/05/2025.
//

import SwiftUI
import CoreData

struct TaskRow: View {
    @ObservedObject var task: Task
    var viewContext: NSManagedObjectContext

    var body: some View {
        NavigationLink(destination: TaskDetailView(task: task)) {
            HStack {
                Image(systemName: task.isDone ? "checkmark.circle.fill" : "circle")
                    .onTapGesture {
                        withAnimation {
                            task.isDone.toggle()
                            try? viewContext.save()
                        }
                    }
                VStack(alignment: .leading) {
                    Text(task.title ?? "")
                    if let dueDate = task.dueDate {
                        Text(dueDate, style: .date)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
            }
        }
    }
}
