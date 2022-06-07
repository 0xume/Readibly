//
//  Action.swift
//  Readibly
//
//  Created by Andrew Ushakov on 5/13/22.
//

import UIKit

enum ActionType: String {
  case newCatalogue = "NewCatalogue"
  case finishedBooks = "FinishedBooks"
  case openedBooks = "OpenedBooks"

}

enum Action: Equatable {
  case finishedBooks
  case openedBooks
  case newCatalogue

  init?(shortcutItem: UIApplicationShortcutItem) {
    guard let type = ActionType(rawValue: shortcutItem.type) else {
      return nil
    }

    switch type {
    case .newCatalogue:
        self = .newCatalogue
    case .finishedBooks:
        self = .finishedBooks
    case .openedBooks:
        self = .openedBooks
    }
  }
}

class ActionService: ObservableObject {
  static let shared = ActionService()

  @Published var action: Action?
}
