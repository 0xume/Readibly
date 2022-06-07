//
//  ClosedBooksView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/12/22.
//

import SwiftUI

struct FinishedBooksView: View {
    static var tag: String? = "Finished"

    let finishedBooks: FetchRequest<Book>
    let showClosedBooks = true

    @State private var sortDescriptor = \Book.account

    init() {
        finishedBooks = FetchRequest<Book>(entity: Book.entity(), sortDescriptors: [
            NSSortDescriptor(keyPath: \Book.title, ascending: false)
        ], predicate: NSPredicate(format: "closed = %d", showClosedBooks))
    }

    @EnvironmentObject var dataController: DataController
    @State private var showOrganizer = false

    @ViewBuilder var emptyList: some View {
             Text("Finished books 🔥")
                 .font(.title)
                 .bold()

             Text("Books marked 'Finished' will be shown here  ")
                 .padding()
                 .multilineTextAlignment(.center)
                 .foregroundColor(.secondary)
             Text("Tap the + button above to add a book 👆")
                .foregroundColor(.secondary)
     }

    var body: some View {
        NavigationView {
                VStack {
                    if finishedBooks.wrappedValue.isEmpty {
                        emptyList
                    } else {
                        List {
                            Section(header: BooksViewHeader(
                                showClosedBooks: showClosedBooks,
                                sortDescriptor: $sortDescriptor)
                            ) {
                                ForEach(finishedBooks.wrappedValue.sorted(by: sortDescriptor)) { book in
                                NavigationLink {
                                   DetailView(book: book)
                                } label: {
                                    BookCellView(
                                        book: book,
                                        defaultImageWidth: 50,
                                        defaultImageHeight: 80,
                                        alignment: .leading,
                                        defaultAlignemnt: true
                                    )
                                    }
                                }.onDelete(perform: removeBook)
                            }
                        }.listStyle(InsetListStyle())
                    }
                }
                    .toolbar {
                        ToolbarItem(placement: .principal) {
                            Text("Finish list 📒")
                                .font(Font.custom("AmericanTypewriter", size: 30))
                                .padding(.leading, 30)
                }
            }
        }
    }

    func removeBook(at offsets: IndexSet) {
        for index in offsets {
            let foundBook = finishedBooks.wrappedValue[index]
            withAnimation {
                dataController.delete(foundBook)
            }
        }
    }
}
