//
//  CatalogueCellView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 3/11/22.
//

import SwiftUI

struct CatalogueCellView: View {
    var catalogue: Catalogue

    var body: some View {
        VStack(alignment: .leading) {
            Text(catalogue.catalogueName)
            Text("\(catalogue.catalogueItems.count) books")
                .foregroundColor(.secondary)
        }
    }
}
