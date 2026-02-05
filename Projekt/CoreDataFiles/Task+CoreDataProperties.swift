//
//  Task+CoreDataProperties.swift
//  Projekt
//
//  Created by OSX on 28/05/2025.
//
//

import Foundation
import CoreData


extension Task {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Task> {
        return NSFetchRequest<Task>(entityName: "Task")
    }

    @NSManaged public var dueDate: Date?
    @NSManaged public var isDone: Bool
    @NSManaged public var title: String?
    @NSManaged public var order: Int16
    @NSManaged public var toCategory: TaskCategory?

}

extension Task : Identifiable {

}
