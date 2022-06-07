//
//  AssetTests.swift
//  ReadbilyTests
//
//  Created by Andrew Ushakov on 4/29/22.
//

import XCTest
@testable import Readibly

class AssetTests: BaseTestCase {
    func testJSONLoadsCorrectly() {
        XCTAssertTrue(Award.allAwards.isEmpty == false, "Readibly failed to load awards.")
    }
}
