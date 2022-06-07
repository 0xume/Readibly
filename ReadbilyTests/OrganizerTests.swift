//
//  OrganizerTests.swift
//  ReadbilyTests
//
//  Created by Andrew Ushakov on 4/17/22.
//

import CoreData
import XCTest
@testable import Readibly

class OrganizerTests: BaseTestCase {
    func testCreatingCatalogue() {
        // Given
        let targerCount = 5

        // When
        for _ in 0..<targerCount {
            _ = Catalogue(context: manajedObjectContext)
        }

        // Then
        XCTAssertEqual(dataController.count(for: Catalogue.fetchRequest()), 5, "There should be 5 catalogues.")
    }

    func testDeletingCatalogues() throws {
        // Given
        try dataController.createSampleData()

        let request = NSFetchRequest<Catalogue>(entityName: "Catalogue")
        let catalogues = try manajedObjectContext.fetch(request)

        // When
        dataController.delete(catalogues[0])

        // Then
        XCTAssertEqual(dataController.count(for: Catalogue.fetchRequest()), 4)
        XCTAssertEqual(dataController.count(for: Book.fetchRequest()), 5)
    }
}
