//
//  MatchStorageManager.swift
//  MatchMate
//
//  Created by Kapoor Hiren on 07/08/25.
//

import CoreData
import Foundation

final class MatchStorageManager {
    private let coreDataManager: CoreDataManager

    init(coreDataManager: CoreDataManager = .shared) {
        self.coreDataManager = coreDataManager
    }

    func save(users: [MatchUser]) {
        let context = coreDataManager.context

        for user in users {
            if !exists(id: user.id, context: context) {
                let entity = MatchEntity(context: context)
                entity.id = user.id
                entity.name = user.name
                entity.age = Int16(user.age)
                entity.location = user.location
                entity.email = user.email
                entity.phone = user.phone
                entity.imageUrl = user.imageUrl
                entity.status = user.status.rawValue
            }
        }

        do {
            try context.save()
        } catch {
            print("Failed to save matches: \(error)")
        }
    }

    func fetchAll() -> [MatchUser] {
        let context = coreDataManager.context
        let request: NSFetchRequest<MatchEntity> = MatchEntity.fetchRequest()

        do {
            let entities = try context.fetch(request)
            return entities.map {
                MatchUser(
                    id: $0.id ?? UUID().uuidString,
                    name: $0.name ?? "",
                    age: Int($0.age),
                    location: $0.location ?? "",
                    email: $0.email ?? "",
                    phone: $0.phone ?? "",
                    imageUrl: $0.imageUrl ?? "",
                    status: MatchUser.Status(rawValue: $0.status ?? "none") ?? .none
                )
            }
        } catch {
            print("Failed to fetch: \(error)")
            return []
        }
    }

    func updateStatus(for id: String, to status: MatchUser.Status) {
        let context = coreDataManager.context
        let request: NSFetchRequest<MatchEntity> = MatchEntity.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", id)

        do {
            if let entity = try context.fetch(request).first {
                entity.status = status.rawValue
                try context.save()
            }
        } catch {
            print("Failed to update status: \(error)")
        }
    }

    private func exists(id: String, context: NSManagedObjectContext) -> Bool {
        let request: NSFetchRequest<MatchEntity> = MatchEntity.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", id)

        do {
            return try context.count(for: request) > 0
        } catch {
            return false
        }
    }
}
