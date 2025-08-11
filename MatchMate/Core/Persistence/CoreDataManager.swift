//
//  CoreDataManager.swift
//  MatchMate
//
//  Created by Kapoor Hiren on 07/08/25.
//

import CoreData

final class CoreDataManager {
    static let shared = CoreDataManager()


    lazy var container: NSPersistentContainer = {
        let container = NSPersistentContainer(name: Constants.CoreData.containerName)
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("CoreData failed: \(error)")
            }
        }
        return container
    }()

    var context: NSManagedObjectContext {
        container.viewContext
    }

    func saveContext() {
        let context = container.viewContext
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("CoreData save error: \(error)")
            }
        }
    }
}
