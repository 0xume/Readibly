//
//  OrganizeBookAddView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 3/9/22.
//

import SwiftUI

struct OrganizeBookAddView: View {
    @FetchRequest(entity: Catalogue.entity(), sortDescriptors: []) var catalogues: FetchedResults<Catalogue>
    @Environment(\.dismiss) var dismiss

    var book: Book
    var body: some View {
        VStack {
            List {
                Section {
                    ForEach(catalogues) { catalogue in
                        VStack(alignment: .leading) {
                            Text(catalogue.catalogueName)
                            Text("\(catalogue.catalogueItems.count) books")
                        .foregroundColor(.secondary)
                        }.onTapGesture {
                            catalogue.addToBooks(book)
                            dismiss.callAsFunction()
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
