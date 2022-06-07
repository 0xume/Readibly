//
//  ReadiblyUITests.swift
//  ReadiblyUITests
//
//  Created by Andrew Ushakov on 5/14/22.
//

import XCTest
class ReadiblyUITests: XCTestCase {
    var app: XCUIApplication!

    override func setUpWithError() throws {
       continueAfterFailure = false
       app = XCUIApplication()
       app.launchArguments = ["enable-testing"]
       app.launch()
    }

    func testAppHas4Buttons() {
        XCTAssertEqual(app.tabBars.buttons.count, 4, "There should 4 buttons in a tabbar.")
    }

//    func testAddingBooks() {
//        app.buttons["Add"].tap()
//        app.buttons["Find online 📱"].tap()
//
//        app.textbuttons["dlkasl;fk"].tap()
//    }

    func testAddingCatalogues() {
        app.buttons["Organizer"].tap()
        XCTAssertEqual(app.tables.cells.count, 0, "There should not be any catalogues yet.")

        for tapCount in 1...5 {
            app.buttons["Add"].tap()
            XCTAssertEqual(app.tables.cells.count, tapCount, "A new catalogue should appear here.")
        }
    }

    func testAddingBooks() {
        app.buttons["Add"].tap()
        app.buttons["Find online 📱"].tap()

        sleep(1)
        app.textFields["Search..."].tap()
        app.textFields["Search..."].typeText("Manson")
        app.buttons["Return"].tap()

        app.tables.cells.element(boundBy: 0).tap()
        XCTAssertEqual(app.tables["Home"].cells.count, 1, "There should be a new book.")
    }

    func testDeletingBooks() {
        let title = "Marilyn Manson: долгий, трудный путь из ада, Мерилин Мэнсон, Нил Штраус"
        testAddingBooks()

        app.tables["Home"].cells[title].swipeLeft()
        app.buttons["Delete"].tap()

        XCTAssertFalse(app.buttons[title].exists, "This book should be deleted.")
    }

    func testChangingIcons() {
        testAddingBooks()

        app.tables.cells.element(boundBy: 0).tap()

        sleep(1)
        app.buttons["Start"].tap()
        app.buttons["Let's do that 🎇"].tap()
        app.buttons["Finish"].tap()
        app.buttons["Yup 🥧"].tap()

        sleep(1)
        app.buttons["Finished"].tap()
        XCTAssertEqual(app.tables.cells.count, 1, "Our finished book should be stored here.")
    }

    func testAddBookToCatalogue() {
        app.buttons["Organizer"].tap()
        app.buttons["Add"].tap()

        app.buttons["Opened"].tap()
        testAddingBooks()

        app.tables.cells.element(boundBy: 0).tap()
        sleep(1)
        app.buttons["Add"].tap()
        app.tables.cells.element(boundBy: 0).tap()

        app.buttons["Organizer"].tap()
        app.tables.cells.element(boundBy: 0).tap()

        XCTAssertEqual(app.tables["OrganizerDetail"].cells.count, 1, "There should be 1 book.")
    }
}
