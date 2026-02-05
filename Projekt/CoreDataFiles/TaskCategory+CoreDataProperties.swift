//
//  TaskCategory+CoreDataProperties.swift
//  Projekt
//
//  Created by OSX on 28/05/2025.
//
//

import Foundation
import CoreData


extension TaskCategory {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<TaskCategory> {
        return NSFetchRequest<TaskCategory>(entityName: "TaskCategory")
    }

    @NSManaged public var name: String?
    @NSManaged public var toTask: NSSet?

    public var tasksArray: [Task] {
        let set = toTask as? Set<Task> ?? Set<Task>()
        return set.sorted { $0.order < $1.order}
    }
}

// MARK: Generated accessors for toTask
extension TaskCategory {

    @objc(addToTaskObject:)
    @NSManaged public func addToToTask(_ value: Task)

    @objc(removeToTaskObject:)
    @NSManaged public func removeFromToTask(_ value: Task)

    @objc(addToTask:)
    @NSManaged public func addToToTask(_ values: NSSet)

    @objc(removeToTask:)
    @NSManaged public func removeFromToTask(_ values: NSSet)

}

extension TaskCategory : Identifiable {

}
