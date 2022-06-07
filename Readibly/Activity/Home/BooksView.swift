//
//  HomeView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/10/22.
//

import SwiftUI
import CoreData

enum AddBook {
    case barcode
    case hand
    case online
}

struct BooksView: View {
    static var openTag: String? = "Open"
    static var finishTag: String? = "Finish"

    @Environment(\.colorScheme) var colorScheme
    @StateObject var viewModel: ViewModel

    @State private var showOptions = false
    @State private var addNewBook = false
    @State private var selection: AddBook = .barcode

   @ViewBuilder var emptyList: some View {
       VStack {
           if viewModel.showFinishedBooks {
                   Text("Your finished books 📓")
                       .font(.title)
                       .bold()
                   Text("All finished books will be shown here!")
                       .padding()
                       .foregroundColor(.secondary)
                   Text("Tap the + button above to add a book 👆")
                       .foregroundColor(.secondary)
           } else {
               Text("Your opened books 📗")
                   .font(.title)
                   .bold()

               Text("All opened books will be shown here!")
                   .padding()
                   .foregroundColor(.secondary)

               Text("Tap the + button above to add a book 👆")
                   .foregroundColor(.secondary)
           }
       }.accessibilityElement(children: .combine)
   }

    var body: some View {
        NavigationView {
            VStack {
                if viewModel.booksController.fetchedObjects == nil {
                    emptyList
                } else {
                    List {
                        Section(header: BooksViewHeader(
                            filteredBooks: $viewModel.books,
                            showFinishedBooks: viewModel.showFinishedBooks
                        )) {
                        ForEach(viewModel.sortedBooks(using: viewModel.sortOrder)) { book in
                            NavigationLink {
                                DetailView(book: book)
                            } label: {
                                BookCellView(book: book)
                            }
                    }.onDelete { offsets in
                        viewModel.delete(offsets)
                    }
                }
            }
                    .searchable(text: $viewModel.searchText.onChange(viewModel.applyFilter))
              .listStyle(PlainListStyle())
              .accessibilityIdentifier("Home")
            }
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                if viewModel.showFinishedBooks {
                    Text("Finished 📒")
                        .font(Font.custom("AmericanTypewriter", size: 30))
                        .accessibilityLabel("Finsihed books")
                } else {
                    Text("Opened 📚")
                        .font(Font.custom("AmericanTypewriter", size: 30))
                        .accessibilityLabel("Opened books")
                }
            }

            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    self.showOptions.toggle()
                } label: {
                    Image(systemName: "plus.circle")
                        .foregroundColor(colorScheme == .dark ? .white : .black)
                        .font(.title3)
            }
        }
    } .confirmationDialog("Add a new book", isPresented: $showOptions, titleVisibility: .visible) {
                Button("Barcode scanner 📠" ) {
                    selection = .barcode
                    self.addNewBook.toggle()
                }

                Button("Find online 📱") {
                    selection = .online
                    self.addNewBook.toggle()
                }

                Button("Add by hand 🤌") {
                    selection = .hand
                    self.addNewBook.toggle()
                }
    }
    .sheet(isPresented: $addNewBook) {
                switch selection {
                case .barcode:
                    NavigationView {
                        BarCodeScanner(finished: viewModel.showFinishedBooks)
                            .navigationBarTitleDisplayMode(.inline)
                            .navigationBarItems(
                                leading:
                                    Button("Cancel") { self.addNewBook.toggle() },
                                trailing:
                                    Button(action: {
                                        viewModel.turnOnFlashlight.toggle()
                                        viewModel.turnTorch()
                                    }, label: {
                                        Image(systemName: "flashlight.off.fill")
                                    })
                            )
                    }
                case .hand:
                    ManualView()
                case .online:
                    OnlineSearch(finished: viewModel.showFinishedBooks)
                }
            }
        }
        .accentColor(colorScheme == .dark ? .white : .black)
    }

    init(dataController: DataController, showFinishedBooks: Bool) {
        let viewModel = ViewModel(dataController: dataController, showFinishedBooks: showFinishedBooks)
        _viewModel = StateObject(wrappedValue: viewModel)
    }
}

struct BooksView_Previews: PreviewProvider {
    static var dataController = DataController.preview

    static var previews: some View {
        BooksView(dataController: DataController.preview, showFinishedBooks: false)
    }
}
