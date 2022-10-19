//
//  DetailListView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/27/22.
//

import SwiftUI

struct OrganizerDetailView: View {
    @EnvironmentObject var dataController: DataController
    @ObservedObject var catalogue: FetchedResults<Catalogue>.Element

    @State private var openedList = [Book]()
    @State private var closedList = [Book]()

    @State private var title: String

    init(catalogue: FetchedResults<Catalogue>.Element) {
        self.catalogue = catalogue
        _title = State(wrappedValue: catalogue.catalogueName)
    }

    @ViewBuilder var emptyList: some View {
            Text("Catalogue books 📔")
                .font(.title)
                .bold()

            Text("You haven't added anything here yet.")
                .padding()
                .foregroundColor(.secondary)
            Text("Add new books from the opened or the finished section!")
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)

            Text("By the way, you can change the name of this catalogue by tapping it atop 👆")
                .padding()
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
    }

    var body: some View {
        VStack {
            if catalogue.catalogueItems.isEmpty {
                emptyList
            } else {
                List {
                    if openedList.count != 0 {
                        Section(header: OrganizerViewHeader(
                            list: openedList, showFinishedBooks: false)) {
                            ForEach(openedList) { book in
                                NavigationLink(destination: DetailView(book: book)) {
                                    BookCellView(book: book)
                                }
                            }.onDelete { offset in
                                removeBook(at: offset, list: openedList)
                            }
                        }
                    }
                    if closedList.count != 0 {
                        Section(header: OrganizerViewHeader(
                            list: closedList, showFinishedBooks: true)) {
                            ForEach(closedList) { book in
                                NavigationLink(destination: DetailView(book: book)) {
                                    BookCellView(book: book)
                                }
                            }.onDelete { offset in
                                removeBook(at: offset, list: closedList)
                            }
                        }
                    }
                }
                .listStyle(.plain)
                .task {
                    applyFilter()
                }
                .accessibility(identifier: "OrganizerDetail")
            }
        }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    TextField("Catalogue name", text: $title.onChange(update))
                        .font(.headline)
            }
        }
    }

    func applyFilter() {
        openedList = catalogue.catalogueItems.filter { $0.finished == false }
        closedList = catalogue.catalogueItems.filter { $0.finished == true }
    }

    func update() {
        catalogue.objectWillChange.send()
        catalogue.name = title
    }

    func removeBook(at offsets: IndexSet, list: [Book]) {
        for index in offsets {
            let book = list[index]
            withAnimation {
                catalogue.removeFromBooks(book)
                applyFilter()
            }
            dataController.save()
        }
    }
}
