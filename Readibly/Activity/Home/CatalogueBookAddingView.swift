//
//  CatalogueAdding.swift
//  Readibly
//
//  Created by Andrew Ushakov on 5/28/22.
//

import SwiftUI

struct CatalogueBookAddingView: View {
    @EnvironmentObject var dataController: DataController

    @FetchRequest(entity: Catalogue.entity(), sortDescriptors: []) var catalogues: FetchedResults<Catalogue>

    @Environment(\.dismiss) var dismiss

    var book: Book

    @ViewBuilder var emptyList: some View {
         Text("No catalogues 🗳")
             .font(.title)
             .bold()

         Text("You haven't created any catalogues yet")
             .padding()
             .foregroundColor(.secondary)
         Text("Please, add new ones in Organizer 👆")
             .foregroundColor(.secondary)
             .padding(.horizontal)

    }

    var body: some View {
        VStack {
            if catalogues.isEmpty {
                emptyList.accessibilityElement(children: .combine)
            } else {
                List {
                    Section {
                        ForEach(catalogues) { catalogue in
                            VStack(alignment: .leading) {
                                Text(catalogue.catalogueName)
                                Text("\(catalogue.catalogueItems.count) books")
                            }
                            .onTapGesture {
                                catalogue.addToBooks(book)

                                dismiss()
                            }
                        }
                    } header: {
                        HStack {
                            Text("Your lists")
                        }
                    }
                }.listStyle(.plain)
            }
        }
    }
}
