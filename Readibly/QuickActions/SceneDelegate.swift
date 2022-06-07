//
//  SceneDelegate.swift
//  Readibly
//
//  Created by Andrew Ushakov on 5/11/22.
//

import SwiftUI

class SceneDelegate: NSObject, UIWindowSceneDelegate {
    private let actionService = ActionService.shared

    func windowScene(
        _ windowScene: UIWindowScene,
        performActionFor shortcutItem: UIApplicationShortcutItem,
        completionHandler: @escaping (Bool) -> Void
      ) {
          actionService.action = Action(shortcutItem: shortcutItem)
          completionHandler(true)
    }
}
