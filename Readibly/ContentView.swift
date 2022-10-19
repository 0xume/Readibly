//
//  ContentView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/10/22.
//

import SwiftUI

struct ContentView: View {
    @SceneStorage("selectedView") var selectedView: String?
    @EnvironmentObject var dataController: DataController
    @EnvironmentObject var actionService: ActionService
    @Environment(\.scenePhase) var scenePhase

    var body: some View {
        TabView(selection: $selectedView) {
            BooksView(dataController: dataController, showFinishedBooks: false)
                .tag(BooksView.openTag)
                .tabItem {
                    Image(systemName: "book")
                          Text("Opened")
                }

            BooksView(dataController: dataController, showFinishedBooks: true)
                .tag(BooksView.finishTag)
                .tabItem {
                    Image(systemName: "book.closed")
                    Text("Finished")
                }

             OrganizerView()
                .tag(OrganizerView.tag)
                .tabItem {
                    Image(systemName: "books.vertical")
                    Text("Organizer")
                }

             Settings()
                .tag(Settings.tag)
                .tabItem {
                    Image(systemName: "gearshape")
                    Text("Settings")
            }

        }.onChange(of: scenePhase) { newValue in
            switch newValue {
            case .active:
              performActionIfNeeded()
            default:
              break
            }
        }
    }

    func performActionIfNeeded() {
      guard let action = actionService.action else { return }

      switch action {
      case .finishedBooks:
          selectedView = BooksView.finishTag
      case .openedBooks:
          selectedView = BooksView.openTag
      case .newCatalogue:
          selectedView = OrganizerView.tag

          let catalogue = Catalogue(context: dataController.container.viewContext)
          catalogue.name = "New Catalogue"
      }

      actionService.action = nil
    }
}

struct ContentView_Previews: PreviewProvider {
    static var dataController = DataController.preview

    static var previews: some View {
        ContentView()
            .environment(\.managedObjectContext, dataController.container.viewContext)
            .environmentObject(dataController)
    }
}
