//
//  HandAddView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/16/22.
//

import SwiftUI

struct ManualView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var dataController: DataController

    @State private var title = ""
    @State private var authors = [String]()
    @State private var subtitle = ""
    @State private var pageCount = ""
    @State private var language = ""
    @State private var publisher = ""
    @State private var isbn = ""
    @State private var publicationDate = ""
    @State private var description = ""
    @State private var authorName = ""

    @State private var showImagePicker = false
    @State private var inputImage: UIImage?

    @State private var finished = false
    var body: some View {
        NavigationView {
            Form {
                Section {
                    TextField("Title", text: $title)
                } header: {
                    Text("Title")
                }

                Section {
                    TextField("Author name", text: $authorName)
                    Button {
                        authors.append(authorName)
                        authorName = ""
                    } label: {
                        Label("Add new author", systemImage: "plus")
                    }
                }
                Section {
                    ForEach(0..<authors.count, id: \.self) { author in
                            Text(authors[author])
                    }.onDelete(perform: delete)
                } header: {
                    Text("Authors")
                }

                Section {
                    TextField("Subtitle", text: $subtitle)
                    TextField("Page count", text: $pageCount)
                    TextField("Language (2 first letters)", text: $language)
                    TextField("Publisher", text: $publisher)
                    TextField("Publication Date", text: $publicationDate)
                    TextField("ISBN", text: $isbn)
                } header: {
                    Text("Book info")
                }

                Section {
                    Button {
                        self.showImagePicker.toggle()
                    } label: {
                        HStack {
                            Image(uiImage: inputImage ?? UIImage(imageLiteralResourceName: "No photo"))
                                .resizable()
                                .frame(width: 80, height: 80)

                            Spacer()

                            Text("<- Tap to add an image")
                        }
                    }

                } header: {
                    Text("Photo")
                }

                Section {
                    TextField("Description", text: $description)
                    Toggle(isOn: $finished, label: {
                        Text("Finished")
                    })
                } header: {
                    Text("Description")
                }.sheet(isPresented: $showImagePicker) {
                    ImagePicker(image: self.$inputImage)
                }

                Section {
                    Button("Save") {
                        let book = Book(context: self.dataController.container.viewContext)
                        book.title = title
                        book.subtitle = subtitle
                        book.publisher =  publisher
                        book.authors = NSArray(array: authors)
                        book.imageLinks = NSDictionary(
                            dictionary: [
                                "thumbnail": inputImage?.toJpegString(compressionQuality: 0.6) as Any
                            ]
                        )
                        book.publishedDate = publicationDate
                        book.pageCount = Int16(pageCount) ?? 0
                        book.language =  language
                        book.finished = finished
                        book.account =  description
                        book.creationDate = Date()

                        dataController.save()
                        dismiss()
                    }.disabled(title.isEmpty)
                }
            }
                .navigationBarTitle("New book")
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

    func delete(at offsets: IndexSet) {
        authors.remove(atOffsets: offsets)
    }
}
