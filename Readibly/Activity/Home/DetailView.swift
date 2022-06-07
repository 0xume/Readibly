//
//  DetailView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/16/22.
//

import SwiftUI

struct DetailView: View {
    @AppStorage("showMore") var showMore = true
    @Environment(\.colorScheme) var colorScheme
    @EnvironmentObject var dataController: DataController

    @State private var isExpanded = false
    @State private var showActionSheet = false
    @State private var showAddView = false

    let book: Book

    @State private var finished: Bool
    @State private var startDate: Date?
    @State private var finishDate: Date?

    var dialogTitle: LocalizedStringKey {
        switch (finishDate, startDate) {
        case (nil, nil):
            return LocalizedStringKey("You want to start reading this book ?")
        case (nil, _):
            return LocalizedStringKey("You've already read this book ?")
        default:
            return LocalizedStringKey("You want to reread this book ?")
        }
    }

    var confirmationButton: LocalizedStringKey {
        switch (finishDate, startDate) {
        case (nil, nil):
            return LocalizedStringKey("Let's do that 🎇")
        case (nil, _):
            return LocalizedStringKey("Yup 🥧")
        default:
            return LocalizedStringKey("Why not? 🐠")
        }
    }

    var denialButton: LocalizedStringKey {
        switch (finishDate, startDate) {
        case (nil, nil):
            return LocalizedStringKey("Maybe later 🍹")
        case (nil, _):
            return LocalizedStringKey("Not yet 🔥")
        default:
            return LocalizedStringKey("Cut me some slack 🛀")
        }
    }

    init(book: Book) {
        self.book = book

        _finished = State(wrappedValue: book.finished)
        _startDate = State(wrappedValue: book.startDate)
        _finishDate = State(wrappedValue: book.finishDate)
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack {
                VStack {
                    if book.bookImages["thumbnail"]?.contains("http") == false {
                        if let data = Data(
                            base64Encoded: book.bookImages["thumbnail"]!,
                            options: .ignoreUnknownCharacters
                        ) {
                            Image(uiImage: UIImage(data: data)!)
                                .resizable()
                                .frame(width: 190, height: 240)
                        }
                    } else {
                        URLImageView(urlString: book.bookImages["thumbnail"])
                            .frame(width: 190, height: 240)
                    }

                    VStack(alignment: .center) {
                        Text(book.bookTitle)
                                .font(.title3)
                                .fontWeight(.bold)
                                .multilineTextAlignment(.center)
                                .padding()
                        Text(book.bookAuthors.joined(separator: ", "))
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                                .offset(y: -10)

                        RatingView(rating: book.averageRating)
                            .padding(.bottom)
                    }
                }
                VStack {
                    if finished {
                        Button {
                            showActionSheet.toggle()
                        } label: {
                            Text("Reread")
                                .bold()
                        }
                    } else {
                        Button {
                            showActionSheet.toggle()
                        } label: {
                            Text(startDate == nil ? "Start" : "Finish" )
                                .bold()
                        }
                    }
                }.foregroundColor(colorScheme == .light ? .white : .black)

                    .frame(width: 250, height: 45)
                    .background(colorScheme == .dark ? .white : .black)
                    .clipShape(Capsule())
                    .confirmationDialog(
                        dialogTitle,
                        isPresented: $showActionSheet,
                        titleVisibility: .visible
                    ) {
                        Button(confirmationButton) {
                            switch (finishDate, startDate) {
                            case (nil, nil):
                                startDate = Date()
                            case (nil, _):
                                finishDate = Date()
                                finished = true
                            default:
                                startDate = nil
                                finishDate = nil
                                finished = false
                            }
                            update()
                        }

                        Button(denialButton, role: .cancel, action: {})
                    }

            if book.account != nil {

                Divider().padding()

                VStack(alignment: .leading) {
                    Text("Publisher Description")
                        .fontWeight(.heavy)
                        .padding([.leading, .bottom])

                    if showMore {
                    Text(book.bookDetail)
                            .lineLimit(isExpanded ? nil : 3)
                            .overlay(
                                GeometryReader { proxy in
                                    if book.bookDetail.count > 150 {
                                        Button {
                                            withAnimation {
                                                isExpanded = true
                                            }
                                        } label: {
                                            if isExpanded == false {
                                                Text("More")
                                                    .foregroundColor(colorScheme == .light ? .black : .white)
                                                    .fontWeight(.heavy)
                                                    .font(.callout)
                                                    .padding(.leading)
                                                    .background(
                                                colorScheme == .dark ? Color.black.opacity(0.95)
                                                : Color.white.opacity(0.95))
                                        }
                                    }.frame(
                                        width: proxy.size.width,
                                        height: proxy.size.height,
                                        alignment: .bottomTrailing
                                    )
                                }
                            })
                        .padding()
                    } else {
                        Text(book.bookDetail)
                            .padding()
                        }
                    }
                }

                Divider().padding()

                PreventableScrollView(canScroll: book.bookPublisher.count > 8 ? true : false) {
                        HStack {
                            info(
                                 title: "Length",
                                 value: String(book.bookPageCount),
                                 additional: Text("Pages")
                            )

                            info(title: "Released", value: book.bookPublishedDate)

                            info(title: "Language", value: book.bookLanguage)

                            info(title: "Seller", value: book.bookPublisher)
                        }
                    }

                Divider().padding()

                Group {
                    HStack {
                        Text("Reading Info")
                            .fontWeight(.heavy)

                        Spacer()
                    }

                    HStack {
                        Text("Start:")
                            .bold()
                        Text("\(startDate?.formatted(date: .abbreviated, time: .omitted) ?? "None 😶‍🌫️")")

                        Spacer()

                        Divider()

                        Text("Finish:")
                            .bold()
                        Text("\(finishDate?.formatted(date: .abbreviated, time: .omitted) ?? "None 🫠")")

                        Spacer()
                    }
                    HStack {
                        if (finishDate != nil) && (startDate != nil) {
                            Text("Time period:")
                                .bold()
                            Text("\(finishDate! - startDate!) days")
                        }
                    }
                }.padding([.leading, .bottom])

            }.toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        self.showAddView.toggle()
                    } label: {
                        Image(systemName: "plus.circle")
                            .foregroundColor(colorScheme == .dark ? .white : .black)
                            .font(.title3)
                    }
                }
            }
        }.sheet(isPresented: $showAddView) {
            CatalogueBookAddingView(book: book)
        }.onDisappear(perform: dataController.save)
    }

    @ViewBuilder func info(
        title: LocalizedStringKey,
        value: String,
        additional: Text? = Text("")
    ) -> some View {
        Divider()
            VStack {
                Text(title)
                    .font(.footnote)
                    .fontWeight(.bold)
                    .textCase(.uppercase)
                    .foregroundColor(.secondary)
                    .padding(.bottom, 5)

                Text(value)
                    .bold()
                    .textCase(.uppercase)
                    .font(.callout)

                additional
                    .font(.footnote)
            }.accessibilityElement(children: .combine)
    }
    func update() {
        dataController.objectWillChange.send()
        book.finished = finished
        book.startDate = startDate
        book.finishDate = finishDate
    }
}

struct DetailView_Previews: PreviewProvider {
    static var previews: some View {
        DetailView(book: Book.example)
    }
}
