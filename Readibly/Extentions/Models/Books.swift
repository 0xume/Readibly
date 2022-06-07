//
//  Book.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/11/22.
//

import SwiftUI

struct Books: Codable {
    var items: [BookItem]
}

struct BookItem: Codable, Identifiable, Equatable {
    let id: String
    var volumeInfo: VolumeInfo

    static func == (lhs: BookItem, rhs: BookItem) -> Bool {
        lhs.id == rhs.id
    }
}

struct VolumeInfo: Codable {
    var title: String
    var subtitle: String?
    var authors: [String]?
    var publishedDate: String?
    var pageCount: Int?
    var language: String?
    var imageLinks: [String: String]?
    var description: String?
    var publisher: String?
    var averageRating: Float?
    var volumeInfoAuthors: [String] {
        authors ?? []
    }

    var volumeInfoImageLinks: [String: String] {
        imageLinks ?? [:]
    }
}
