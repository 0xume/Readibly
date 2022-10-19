//
//  OrganizeView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/12/22.
//

import SwiftUI

struct OrganizerView: View {
    static var tag: String? = "Organizer"

    @EnvironmentObject var dataController: DataController
    @EnvironmentObject var actionService: ActionService

    @FetchRequest(
        entity: Catalogue.entity(),
        sortDescriptors: [NSSortDescriptor(keyPath: \Catalogue.name, ascending: true)]
    ) var catalogues: FetchedResults<Catalogue>

    @Environment(\.colorScheme) var colorScheme

    @ViewBuilder var emptyList: some View {
        VStack {
            Text("Your catalogues 🗳")
                .font(.title)
                .bold()

            Text("You can sort your books here!")
                .padding()
                .foregroundColor(.secondary)
            Text("Tap the + button above to add a catalogue 👆")
                .foregroundColor(.secondary)
                .padding(.horizontal)
        }.accessibilityElement(children: .combine)
    }

    var body: some View {
        NavigationView {
            VStack {
                if catalogues.isEmpty {
                   emptyList
                } else {
                    List {
                        Section {
                            ForEach(catalogues) { catalogue in
                                NavigationLink(destination: OrganizerDetailView(catalogue: catalogue)) {
                                    VStack(alignment: .leading) {
                                        Text(catalogue.catalogueName)
                                        Text("\(catalogue.catalogueItems.count) books")
                                            .foregroundColor(.secondary)
                                    }.accessibilityElement(children: .combine)
                                }
                            }.onDelete(perform: removeCatalogue)
                        } header: {
                            HStack {
                                Text("Your lists")
                                }
                            }
                        }.listStyle(.plain)
                    }
                }.toolbar {
                    ToolbarItem(placement: .principal) {
                        Text("Organizer 🗂")
                            .font(Font.custom("AmericanTypewriter", size: 30))
                    }

                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button {
                            createCatalogue()
                        } label: {
                            Image(systemName: "plus.circle")
                                .foregroundColor(colorScheme == .dark ? .white : .black)
                                .font(.title3)
                    }
                }
            }
        }
    }
    func removeCatalogue(at offsets: IndexSet) {
        for index in offsets {
            withAnimation {
                dataController.delete(catalogues[index])
            }
        }
    }

    func createCatalogue() {
        let newCatalogue = Catalogue(context: dataController.container.viewContext)
        newCatalogue.name = "New Catalogue"
        dataController.save()
    }
}

struct OrganizeView_Previews: PreviewProvider {
    static var previews: some View {
        OrganizerView()
    }
}
