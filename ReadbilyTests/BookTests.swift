//
//  BookTests.swift
//  ReadbilyTests
//
//  Created by Andrew Ushakov on 4/16/22.
//

import CoreData
import XCTest
@testable import Readibly

class BookTests: BaseTestCase {
    func testAddingBooks() {
        // Given
        let targetCount = 5

        // When
        for _ in 0..<targetCount {
            _ = Book(context: manajedObjectContext)
        }

        // Then
        XCTAssertEqual(dataController.count(for: Book.fetchRequest()), targetCount)
    }
}
