//
//  Header.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/26/22.
//

import SwiftUI

enum Filter {
    case optimized
    case title
    case language
}

struct BooksViewHeader: View {
    var showFinishedBooks = false

    @Binding var filteredBooks: [Book]

    @State private var showOrganizer = false

    init(filteredBooks: Binding<[Book]>, showFinishedBooks: Bool) {
        self._filteredBooks = filteredBooks
        self.showFinishedBooks = showFinishedBooks
    }
    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            HStack {
                Text(showFinishedBooks ? "Finished" : "To Read")

                ZStack {
                    RoundedRectangle(cornerRadius: 5)
                        .frame(width: 20, height: 20)
                    Text("\(filteredBooks.count)")
                        .foregroundColor(.white)
                }.accessibilityLabel(Text("\(filteredBooks.count) book(s)"))
            }.accessibilityElement(children: .combine)

            Spacer()

            Button {
                self.showOrganizer.toggle()
            } label: {
                Image(systemName: "tray.full")
                    .resizable()
                    .foregroundColor(.secondary)
                    .frame(width: 23, height: 18)
            }
                .accessibilityLabel("Sort books")
                .confirmationDialog("Organizer", isPresented: $showOrganizer) {
                    Button("Optimized 🙂") {
                        sortFilter(.optimized)
                    }
                    Button("Title 📓") {
                        sortFilter(.title)
                    }
                    Button("Language 🇺🇸") {
                        sortFilter(.language)
                }
            }
        }
    }

    func sortFilter(_ filter: Filter) {
        withAnimation {
            switch filter {
            case .optimized:
                filteredBooks = filteredBooks.sorted(by: \Book.account)
            case .title:
                filteredBooks = filteredBooks.sorted(by: \Book.title)
            case .language:
                filteredBooks = filteredBooks.sorted(by: \Book.language)
            }
        }
    }
}
