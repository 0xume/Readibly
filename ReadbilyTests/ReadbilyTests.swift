//
//  ReadbilyTests.swift
//  ReadbilyTests
//
//  Created by Andrew Ushakov on 4/16/22.
//

import CoreData
import XCTest
@testable import Readibly

class BaseTestCase: XCTestCase {
    var dataController: DataController!
    var manajedObjectContext: NSManagedObjectContext!

    override func setUpWithError() throws {
       dataController = DataController(inMemory: true)
       manajedObjectContext = dataController.container.viewContext
    }
}
