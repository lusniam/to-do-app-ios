//
//  ContentView.swift
//  Projekt
//
//  Created by OSX on 17/05/2025.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \TaskCategory.name, ascending: true)],
        animation: .default)
    private var categories: FetchedResults<TaskCategory>
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Task.order, ascending: true)],
        animation: .default)
    private var tasks: FetchedResults<Task>
    
    @State private var refreshID = UUID()
    
    var body: some View {
        NavigationView {
            TaskList(categories: categories, tasks: Array(tasks), viewContext: viewContext)
            .id(refreshID)
            .navigationTitle("To-do")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    NavigationLink(destination: CalendarView()) {
                        Image(systemName: "calendar")
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink(destination: AddEditTaskView(task: nil)) {
                        Image(systemName: "plus")
                    }
                }
            }
            .onAppear {
                refreshID = UUID()
            }
        }
    }
}
