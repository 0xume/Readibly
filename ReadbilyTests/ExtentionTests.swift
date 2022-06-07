//
//  ExtentionTests.swift
//  ReadbilyTests
//
//  Created by Andrew Ushakov on 4/17/22.
//
// swiftlint:disable line_length

import XCTest
import SwiftUI
@testable import Readibly

class ExtentionTests: XCTestCase {
    func testSequenceKeyPathSortingSelf() {
        // Given
        let items = [1, 5, 9, 2]

        // When
        let sortedItems = items.sorted(by: \.self)

        // Then
        XCTAssertEqual(sortedItems, [1, 2, 5, 9], "Sorted items should be ascending.")
    }

    func testSequenceKeyPathSortingCustom() {
        // Given
        struct Item: Equatable {
            let number: Int
        }

        let item1 = Item(number: 5)
        let item2 = Item(number: 10)
        let item3 = Item(number: -9)

        let items = [item2, item3, item1]

        // When
        let sortedItems = items.sorted(by: \.number) {
            $0 > $1
        }

        // Then
        XCTAssertEqual(sortedItems, [item2, item1, item3], "Sorted items should be reversed.")
    }

    func testBindingOnChange() {
        // Given
        var onChangeFunctionRun = false

        func exampleFunctionToCall() {
            onChangeFunctionRun = true
        }

        var storedValue = ""
        let binding = Binding {
            storedValue
        } set: {
            storedValue = $0
        }

        let changedBinding = binding.onChange(exampleFunctionToCall)

        // When
        changedBinding.wrappedValue = "Test"

        // Then
        XCTAssertTrue(onChangeFunctionRun, "The onChange() function didn't work.")
    }

    func testDecodingString() {
        // Given
        let bundle = Bundle(for: ExtentionTests.self)

        // When
        let data = bundle.decode(String.self, from: "DecodableString.json")

        // Then
        XCTAssertEqual("The fool doth think he is wise, but the wise man knows himself to be a fool.", data, "The string should match the content of DecodableString.json")
    }

    func testDecodingDictionary() {
        // Given
        let bundle = Bundle(for: ExtentionTests.self)

        // When
        let data = bundle.decode([String: String].self, from: "DecodableDictionary.json")

        XCTAssertEqual(data.count, 2, "There should be 2 items in DecodableDicionary.json")
        XCTAssertEqual(data["Ichi"], "未来", "The dictionary should contain String to String mappings.")
    }
}
