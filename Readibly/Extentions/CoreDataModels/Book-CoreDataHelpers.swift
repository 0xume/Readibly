//
//  Book-Extention.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/24/22.
//

import SwiftUI

extension Book {
    var bookTitle: String {
        title ?? ""
    }

    enum SortOrder {
        case optimized, title, language
    }

    var bookDetail: String {
        account ?? ""
    }

    var bookPublisher: String {
        publisher ?? "None"
    }

    var bookPageCount: Int {
        Int(pageCount)
    }

    var bookSubtitle: String {
        subtitle ?? ""
    }

    var bookPublishedDate: String {
        publishedDate ?? "None"
    }

    var bookLanguage: String {
        language ?? "None"
    }

    var bookAuthors: [String] {
        authors as? [String] ?? []
    }

    var bookImages: [String: String] {
        imageLinks as? [String: String] ?? [:]
    }

    var bookStartDate: Date {
        startDate ?? Date()
    }

    var bookFinishDate: Date {
        finishDate ?? Date()
    }

    var bookCreationDate: Date {
        creationDate ?? Date()
    }

    static var example: Book {
        let controller = DataController(inMemory: true)
        let viewContext = controller.container.viewContext

        let book = Book(context: viewContext)
        book.title = "Sample book"
        book.account = "This is an example book"
        book.pageCount = 400
        book.authors = NSArray()
        book.finished = false

        return book
    }
}
