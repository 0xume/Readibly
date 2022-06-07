//
//  BookView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 3/11/22.
//

import SwiftUI

struct BookCellView: View {
    var book: Book
    var imageCache = ImageCache.getImageCache()

    var body: some View {
            HStack {
                if book.bookImages["thumbnail"]?.contains("http") == false {
                    if let data = Data(
                        base64Encoded: book.bookImages["thumbnail"]!,
                        options: .ignoreUnknownCharacters
                    ) {
                        Image(uiImage: UIImage(data: data)!)
                            .resizable()
                            .frame(width: 55, height: 80)
                            .padding(.leading)

                        VStack(alignment: .leading) {
                            Text(book.bookTitle)
                                    .font(.callout)
                                    .padding(.bottom, 1)

                            Text(book.bookAuthors.joined(separator: ", "))
                                .font(.footnote)
                                .foregroundColor(.secondary)
                        }.padding(.leading)
                    }
                } else {
                    URLImageView(urlString: book.bookImages["thumbnail"])
                        .frame(width: 80, height: 80)
                    VStack(alignment: .leading) {
                        Text(book.bookTitle)
                            .font(.callout)
                            .padding(.bottom, 1)

                        Text(book.bookAuthors.joined(separator: ", "))
                            .font(.footnote)
                            .foregroundColor(.secondary)
                }
            }
        }
    }
}

struct BookView_Previews: PreviewProvider {
    static var previews: some View {
        BookCellView(book: Book.example)
    }
}
