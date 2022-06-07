//
//  PerformanceTests.swift
//  ReadbilyTests
//
//  Created by Andrew Ushakov on 4/29/22.
//

import XCTest
@testable import Readibly

class PerformanceTests: BaseTestCase {
    func testAwardCalculationPerformance() throws {
        for _ in 1...100 {
            try dataController.createSampleData()
        }

        let awards = Array(repeating: Award.allAwards, count: 13).joined()
        XCTAssertEqual(awards.count, 182, "This checks the awards count is constant. Change this if you add awards.")

        measure {
            _ = awards.filter(dataController.hasEarned).count
        }
    }
}
