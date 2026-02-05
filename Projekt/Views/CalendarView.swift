//
//  CalendarView.swift
//  Projekt
//
//  Created by OSX on 17/05/2025.
//

import SwiftUI
import CoreData

struct CalendarView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \TaskCategory.name, ascending: true)],
        animation: .default)
    private var categories: FetchedResults<Projekt.TaskCategory>
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Task.order, ascending: true)],
        animation: .default)
    private var tasks: FetchedResults<Task>
    @State private var selectedDate = Date()
    
    var body: some View {
        VStack {
            DatePicker(
                "Wybierz datę",
                selection: $selectedDate,
                displayedComponents: .date
            )
            .datePickerStyle(.graphical)
            
            TaskList(categories: categories, tasks: tasks.filter { removeTimeStamp($0.dueDate!) == removeTimeStamp(selectedDate) }, viewContext: viewContext, showEmpty: false)
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink(destination: AddEditTaskView(task: nil)) {
                    Image(systemName: "plus")
                }
            }
        }
        .navigationTitle("Kalendarz")
        Spacer()
    }
    
    private func removeTimeStamp(_ fromDate: Date) -> Date {
        guard let date = Calendar.current.date(from: Calendar.current.dateComponents([.year, .month, .day], from: fromDate)) else {
            fatalError("Nie można usunąć znacznika czasu z daty")
        }
        return date
    }
}
