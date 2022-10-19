//
//  AppDelegate.swift
//  Readibly
//
//  Created by Andrew Ushakov on 5/11/22.
//

import SwiftUI

class AppDelegate: NSObject, UIApplicationDelegate {
    private let actionService = ActionService.shared

    func application(
        _ application: UIApplication,
        configurationForConnecting connectingSceneSession: UISceneSession,
        options: UIScene.ConnectionOptions
    ) -> UISceneConfiguration {
        if let shortcutItem = options.shortcutItem {
              actionService.action = Action(shortcutItem: shortcutItem)
            }

        let configuration = UISceneConfiguration(
              name: connectingSceneSession.configuration.name,
              sessionRole: connectingSceneSession.role
            )
        configuration.delegateClass = SceneDelegate.self
        return configuration
    }
}
