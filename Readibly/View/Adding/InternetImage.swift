//
//  InternetImage.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/19/22.
//

import SwiftUI
import CoreData

struct InternetImage: View {
    var book: Book

    var defaultImageWidth, defaultImageHeight: Double

    var body: some View {
        AsyncImage(url: URL(string: book.bookImages["thumbnail"] ?? "")) { image in
            image.resizable()
            } placeholder: {
               Image("No photo")
                .resizable()
                .frame(width: defaultImageWidth, height: defaultImageHeight)
        }
    }
}

struct InternetImage_Previews: PreviewProvider {
    static var previews: some View {
        InternetImage(book: Book.example, defaultImageWidth: 60, defaultImageHeight: 60)
    }
}
