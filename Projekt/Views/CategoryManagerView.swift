//
//  CategoryManagerView.swift
//  Projekt
//
//  Created by OSX on 17/05/2025.
//


import SwiftUI
import CoreData

struct CategoryManagerView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \TaskCategory.name, ascending: true)],
        animation: .default)
    private var categories: FetchedResults<TaskCategory>
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Task.order, ascending: true)],
        animation: .default)
    private var tasks: FetchedResults<Task>
    
    @State private var categoryName = ""
    @State private var editCategory: TaskCategory? = nil
    @State private var showValidationError = false

    var body: some View {
        VStack {
            HStack {
                TextField(editCategory == nil ? "Nowa kategoria" : "Nowa nazwa dla \(editCategory!.name ?? "")", text: $categoryName)
                if editCategory != nil {
                    Button("Zapisz") {
                        guard !categoryName.isEmpty else {showValidationError = true; return}
                        if let category = editCategory {
                            category.name = categoryName
                            try? viewContext.save()
                        }
                        categoryName = ""
                        editCategory = nil
                    }
                } else {
                    Button("Dodaj") {
                        guard !categoryName.isEmpty else {showValidationError = true; return}
                        let category = TaskCategory(context: viewContext)
                        category.name = categoryName
                        try? viewContext.save()
                        categoryName = ""
                    }
                }
                Button("Anuluj") {
                    categoryName = ""
                    editCategory = nil
                }
            }
            .padding()
            .alert("Tytuł jest wymagany", isPresented: $showValidationError) {
                Button("OK", role: .cancel) {
                    showValidationError = false
                }
            }
            List {
                if categories.isEmpty {
                    Text("Brak kategorii")
                        .foregroundColor(.gray)
                        .italic()
                }
                else {
                    ForEach(categories) { category in
                        Text(category.name ?? "")
                            .onTapGesture {
                                withAnimation {
                                    categoryName = category.name ?? ""
                                    editCategory = category
                                }
                            }
                    }
                    .onDelete { offsets in
                        offsets.map { categories[$0] }.forEach { category in
                            for task in tasks {
                                guard task.toCategory == category else {continue}
                                task.toCategory = nil
                                task.order = Int16(tasks.filter { $0.toCategory == nil }.count)
                            }
                            viewContext.delete(category)
                        }
                        try? viewContext.save()
                    }
                }
            }
        }
        .navigationTitle("Zarządzaj kategoriami")
    }
}
