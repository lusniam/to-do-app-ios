//
//  TaskDetailView.swift
//  Projekt
//
//  Created by OSX on 17/05/2025.
//


import SwiftUI
import CoreData

struct TaskDetailView: View {
    @ObservedObject var task: Task

    var body: some View {
        VStack(spacing: 24) {
            Image("document_icon")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame (width: 100, height: 100)
                .foregroundColor(.accentColor)
                .padding(.top, 32)
            
            Text(task.title ?? "Brak tytułu")
                .font(.title)
                .fontWeight(.bold)
            
            HStack {
                Image(systemName: "calendar")
                Text(task.dueDate != nil ? task.dueDate!.formatted(date: .long, time: .omitted) : "Brak ustawionej daty")
            }
            .font(.headline)
            
            HStack {
                Image(systemName: task.isDone ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(task.isDone ? .green : .gray)
                Text(task.isDone ? "Zakończone" : "Do wykonania")
            }
            .font(.headline)
            
            if let category = task.toCategory {
                HStack {
                    Image(systemName: "tag")
                    Text(category.name!)
                }
                .font(.subheadline)
                .foregroundColor(.secondary)
            }
            Spacer()
            NavigationLink(destination: AddEditTaskView(task: task)) {
                Text("Edytuj zadanie")
            }
        }
        .padding()
        .navigationTitle("Szczegóły zadania")
    }
}
