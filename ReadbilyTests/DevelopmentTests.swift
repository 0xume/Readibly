//
//  DevelopmentTests.swift
//  ReadbilyTests
//
//  Created by Andrew Ushakov on 4/16/22.
//

import CoreData
import XCTest
@testable import Readibly

class DevelopmentTests: BaseTestCase {
    func testSampleDataCreationWorks() throws {
        try dataController.createSampleData()

        XCTAssertEqual(dataController.count(for: Book.fetchRequest()), 5, "There should be 5 sample books.")
        XCTAssertEqual(dataController.count(for: Catalogue.fetchRequest()), 5, "There should be 5 sample catalogues.")
    }

    func testDeleteingAllClearsEverything() throws {
        dataController.deleteAll()

        XCTAssertEqual(dataController.count(for: Book.fetchRequest()), 0, "deletingAll() should delete all books")
        XCTAssertEqual(dataController.count(for: Catalogue.fetchRequest()), 0, "deletingAll() should delete all catalogues")  // swiftlint:disable:this line_length
    }

    func testSampleCatalogueIsEmpty() {
        let catalogue = Catalogue.example
        XCTAssertTrue(catalogue.catalogueItems.isEmpty, "The example catalogue should have no books.")
    }

    func testSampleBooksIsFinished() {
        let book = Book.example
        XCTAssertFalse(book.finished, "The example book should be opened!")
    }
}
