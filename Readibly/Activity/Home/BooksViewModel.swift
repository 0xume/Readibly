//
//  BooksViewModel.swift
//  Readibly
//
//  Created by Andrew Ushakov on 5/29/22.
//

import SwiftUI
import CoreData
import AVFoundation

extension BooksView {
    class ViewModel: NSObject, ObservableObject, NSFetchedResultsControllerDelegate {
        let dataController: DataController
        let showFinishedBooks: Bool

        var sortOrder = Book.SortOrder.optimized

        let booksController: NSFetchedResultsController<Book>

        @Published var books = [Book]()

        @Published var turnOnFlashlight = false

        @Published var searchText = ""

        init(dataController: DataController, showFinishedBooks: Bool) {
            self.dataController = dataController
            self.showFinishedBooks = showFinishedBooks

            let request: NSFetchRequest<Book> = Book.fetchRequest()
            request.sortDescriptors = [NSSortDescriptor(keyPath: \Book.title, ascending: false)]
            request.predicate = NSPredicate(format: "finished = %d", showFinishedBooks)

            booksController = NSFetchedResultsController(
                fetchRequest: request,
                managedObjectContext: dataController.container.viewContext,
                sectionNameKeyPath: nil,
                cacheName: nil
            )

            super.init()
            booksController.delegate = self

            do {
                try booksController.performFetch()
                books = booksController.fetchedObjects ?? []
            } catch {
                print("Failed to fetch our projects!")
            }
        }

        func sortedBooks(using sortOrder: Book.SortOrder) -> [Book] {
            switch sortOrder {
            case .optimized:
                return books.sorted(by: \Book.bookCreationDate)
            case .title:
                return books.sorted(by: \Book.bookTitle)
            case .language:
                return books.sorted(by: \Book.bookLanguage)
            }
        }

        func delete(_ offsets: IndexSet) {
            let allBooks = sortedBooks(using: sortOrder)

            for offset in offsets {
                let book = allBooks[offset]
                dataController.delete(book)
            }
            dataController.save()
        }

        func turnTorch() {
            guard let device = AVCaptureDevice.default(for: .video) else { fatalError() }
                if device.hasTorch {
                    do {
                       try device.lockForConfiguration()

                        if turnOnFlashlight {
                            device.torchMode = .on
                        } else {
                            device.torchMode = .off
                        }
                        device.unlockForConfiguration()
                    } catch {
                        print("Torch could not be used")
                    }
                } else {
                    print("Torch is not available")
            }
        }

        func applyFilter() {
            let cleanedFilter = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
                if cleanedFilter.isEmpty {
                    books = booksController.fetchedObjects ?? []
                } else {
                    books = booksController.fetchedObjects?.filter {
                        $0.bookTitle.localizedCaseInsensitiveContains(cleanedFilter)
                    } ?? []
            }
        }

        func controllerDidChangeContent(_ controller: NSFetchedResultsController<NSFetchRequestResult>) {
            if let newBooks = controller.fetchedObjects as? [Book] {
                books = newBooks
            }
        }
    }
}
