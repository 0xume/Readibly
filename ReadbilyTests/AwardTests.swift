//
//  AwardTests.swift
//  ReadbilyTests
//
//  Created by Andrew Ushakov on 4/29/22.
//

import XCTest
import CoreData
@testable import Readibly

class AwardTests: BaseTestCase {
    let awards = Award.allAwards

    func testAwardIDMatchesName() {
        for award in awards {
            XCTAssertEqual(award.id, award.name, "ID should be the same as a name")
        }
    }

    func testNoAwards() {
        for award in awards {
            XCTAssertFalse(dataController.hasEarned(award: award), "New user shouldn't have earned awards.")
        }
    }

    func testCataloguesAwards() {
        // Given
        let values = [1, 10, 20, 50, 100]

        // When
        for (count, value) in values.enumerated() {
            for _ in 0..<value {
                _ = Catalogue(context: manajedObjectContext)
            }

        let matches = awards.filter { award in
            award.criterion == "сatalogues" && dataController.hasEarned(award: award)
        }

        // Then
        XCTAssertEqual(matches.count, count + 1, "Creating \(value) catalogues should unlock \(count + 1) awards.")

        dataController.deleteAll()
        }
    }

    func testBookAwards() {
        // Given
        let values = [1, 10, 20, 50, 100, 250, 500, 1000]

        // When
        for (count, value) in values.enumerated() {
            for _ in 0..<value {
                let book = Book(context: manajedObjectContext)
                book.finished = true
            }

        let matches = awards.filter { award in
            award.criterion == "finished" && dataController.hasEarned(award: award)
        }

        // Then
        XCTAssertEqual(matches.count, count + 1, "Finishing \(value) books should unlock \(count + 1) awards.")

        dataController.deleteAll()
        }
    }
}
