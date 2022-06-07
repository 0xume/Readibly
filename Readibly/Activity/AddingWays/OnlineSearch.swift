//
//  OnlineSearch.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/11/22.
//

import SwiftUI
import CoreData

struct OnlineSearch: View {
    @EnvironmentObject var dataController: DataController
    @FetchRequest(sortDescriptors: []) var books: FetchedResults<Book>

    @Environment(\.dismiss) var dismiss
    @Environment(\.colorScheme) var colorScheme

    @State private var searchText = ""
    @State private var listOfBooks = Books(items: [])
    @State private var showAlert = false

    var finished: Bool

    var body: some View {
        NavigationView {
            VStack {
                NeumorphicStyleTextField(
                    textField:
                        TextField("Search...",
                                  text: $searchText,
                                onCommit: { found() }),
                        imageName: "magnifyingglass"
                ).padding(.horizontal)

                Spacer()

                if listOfBooks.items.isEmpty {
                    VStack {
                    Text("Search a lot of books here 🕵️")
                        .font(.title2)
                        .bold()
                    Text("You can use a book title or authors 🤩")
                        .padding(.vertical)
                    Text("Tap the book -> + new book in a booklist")
                        .bold()
                    }.accessibilityElement(children: .combine)

                    Spacer()
                } else {
                    List {
                        ForEach(listOfBooks.items) { item in
                            HStack {
                                AsyncImage(
                                    url: URL(string: item.volumeInfo.volumeInfoImageLinks["thumbnail"] ?? "")
                                ) { image in
                                    image.resizable()
                                    } placeholder: {
                                        Image("No photo")
                                            .resizable()
                                            .frame(width: 50, height: 50)
                                    }.frame(width: 50, height: 80)

                                VStack(alignment: .leading) {
                                    Text(item.volumeInfo.title)
                                            .font(.callout)
                                            .padding(.bottom, 1)

                                    Text(item.volumeInfo.volumeInfoAuthors.joined(separator: ", "))
                                            .font(.footnote)
                                            .foregroundColor(.secondary)
                                }.onTapGesture {
                                    for book in books {
                                        if book.title == item.volumeInfo.title
                                            &&
                                            book.authors == item.volumeInfo.authors as NSObject? {
                                                showAlert = true
                                                return
                                        }
                                    }
                                        let book = Book(context: self.dataController.container.viewContext)
                                        book.title = item.volumeInfo.title
                                        book.subtitle = item.volumeInfo.subtitle
                                        book.publisher = item.volumeInfo.publisher
                                        book.authors = NSArray(array: item.volumeInfo.authors ?? [])
                                        book.imageLinks = NSDictionary(dictionary: item.volumeInfo.imageLinks ?? [:])
                                        book.publishedDate = item.volumeInfo.publishedDate
                                        book.pageCount = Int16(item.volumeInfo.pageCount ?? 0)
                                        book.language = item.volumeInfo.language
                                        book.account = item.volumeInfo.description
                                        book.averageRating = item.volumeInfo.averageRating ?? 0
                                        book.finished = finished
                                        book.creationDate = Date()

                                        dataController.save()
                                        dismiss()
                                }
                            }.alert(isPresented: $showAlert) {
                                Alert(
                                    title: Text("Oops!"),
                                    message: Text("You already have this book"),
                                    dismissButton: .default(Text("OK"))
                                )
                            }
                        }
                    }.listStyle(InsetListStyle())
                }
            }
                .navigationTitle("Online Searching 📱")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button("Cancel") {
                            dismiss()
                            }
                        }
                    }
                }
            }
    func found() {
        OnlineSearchManager().sendRequest(title: searchText) { books in
            DispatchQueue.main.async {
                listOfBooks = books
            }
        }
    }
}
