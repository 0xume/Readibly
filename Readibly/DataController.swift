//
//  DataController.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/26/22.
//

import SwiftUI
import CoreData

/// An environment singleton responsible for managing out CoreData stack, inlcuding handling saving,
/// counting fetch requests, and dealing with sample data.
class DataController: ObservableObject {
    /// The lone container used to store all our data.
    let container: NSPersistentContainer
    /// The UserDefaults where we save user data
    let defaults: UserDefaults

    /// Loads and save whether our premium unlock has been purchased.
    var fullVersionUnlocked: Bool {
        get {
            defaults.bool(forKey: "fullVersionUnlocked")
        }
        set {
            defaults.set(newValue, forKey: "fullVersionUnlocked")
        }
    }
    /// Turn on iCloud sync that makes it possible to share one data
    /// amoung myriads of devices with the same iCloud account.
    var cloudSync: Bool {
        get {
            defaults.bool(forKey: "cloudSync")
        }
        set {
            defaults.set(newValue, forKey: "cloudSync")
        }
    }
    /// Initialized a data controller, to either in memory ( for testing purposes )
    /// or on permanent storage ( for use in regular app runs. )
    ///
    ///
    /// - Parameter inMemory: Whether to store data in temporary memory or not.
    /// - Parameter defaults: The UserDefaults suite where user data should be stored
    init(inMemory: Bool = false, defaults: UserDefaults = .standard) {
        self.defaults = defaults
        container = NSPersistentCloudKitContainer(name: "Main", managedObjectModel: Self.model)

        // For testing purposes we create a temporary in-memory
        // database by writing /dev/null so our data is destroyed
        // after the app finished running.
        if inMemory {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }

        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Fatal error loading store: \(error.localizedDescription)")
            }

            #if DEBUG
            if CommandLine.arguments.contains("enable-testing") {
                self.deleteAll()
            }
            #endif
        }
    }

    /// Creates example books and catalogues for testing.
    ///  - Throws: An NSError sent from calling save() on the NSManagedObjectContext
    func createSampleData() throws {
        let viewContext = container.viewContext

        for bookExample in 1...5 {
            let book = Book(context: viewContext)
            book.title = "Book \(bookExample)"
            book.account = "Description"
            book.finished = false
        }

        for catalogueExample in 1...5 {
            let catalogue = Catalogue(context: viewContext)
            catalogue.name = "Catalogue \(catalogueExample)"
        }

        try viewContext.save()
    }

    /// Creates a preview that can easily be used for .enivornmentObject() in a preview section
    /// of your view.
    static var preview: DataController = {
        let dataController = DataController(inMemory: true)
        let viewContext = dataController.container.viewContext

        do {
            try dataController.createSampleData()
        } catch {
            fatalError("Fatal error creating preview: \(error.localizedDescription)")
        }

        return dataController
    }()

    /// Save our CoreData if it was changed. All errors that can appear
    /// are ignored but it should be fine since we have optional attibutes.
    func save() {
        if container.viewContext.hasChanges {
            try? container.viewContext.save()
        }
    }

    func delete(_ object: NSManagedObject) {
        container.viewContext.delete(object)
    }

    func deleteAll() {
        let fetchRequest1: NSFetchRequest<NSFetchRequestResult> = Book.fetchRequest()
        let batchDeleteRequest1 = NSBatchDeleteRequest(fetchRequest: fetchRequest1)
        _ = try? container.viewContext.execute(batchDeleteRequest1)

        let fetchRequest2: NSFetchRequest<NSFetchRequestResult> = Catalogue.fetchRequest()
        let batchDeleteRequest2 = NSBatchDeleteRequest(fetchRequest: fetchRequest2)
        _ = try? container.viewContext.execute(batchDeleteRequest2)
    }

    func count<T>(for fetchRequest: NSFetchRequest<T>) -> Int {
       (try? container.viewContext.count(for: fetchRequest)) ?? 0
    }

    func hasEarned(award: Award) -> Bool {
        switch award.criterion {
        case "finished":
            let fetchRequest: NSFetchRequest<Book> = NSFetchRequest(entityName: "Book")
            fetchRequest.predicate = NSPredicate(format: "finished = true")
            let awardCount = count(for: fetchRequest)
            return awardCount >= award.value
        case "сatalogues":
            let fetchRequest: NSFetchRequest<Catalogue> = NSFetchRequest(entityName: "Catalogue")
            let awardCount = count(for: fetchRequest)
            return awardCount >= award.value
        case "unlock":
            return fullVersionUnlocked
        default:
            // an unknown award criteria
            return false
        }
    }

    static let model: NSManagedObjectModel = {
        guard let url = Bundle.main.url(forResource: "Main", withExtension: "momd") else {
            fatalError("Failed to locate model file.")
        }

        guard let managedObjectModel = NSManagedObjectModel(contentsOf: url) else {
            fatalError("Failed to load model file.")
        }

        return managedObjectModel
    }()
}
