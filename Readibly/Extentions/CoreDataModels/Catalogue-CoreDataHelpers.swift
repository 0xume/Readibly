//
//  Catalogue-CoreDataHelpers.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/27/22.
//

import SwiftUI

extension Catalogue {
    var catalogueName: String {
        name ?? ""
    }

    var catalogueItems: [Book] {
        let set = books as? Set<Book> ?? []
        return set.sorted {
            $0.bookTitle < $1.bookTitle
        }
    }

    static var example: Catalogue {
        let controller = DataController(inMemory: true)
        let viewContext = controller.container.viewContext

        let catalogue = Catalogue(context: viewContext)
        catalogue.name = "Sample catalogue"

        return catalogue
    }
}
