//
//  ReadiblyApp.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/10/22.
//

import SwiftUI

@main
struct ReadiblyApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @StateObject private var dataController: DataController
    @StateObject private var unlockManager: UnlockManager

    @AppStorage("scheme") var scheme = "System mode"
    private let actionService = ActionService.shared

    init() {
        let dataController = DataController()
        let unlockManager = UnlockManager(dataController: dataController)

        _dataController = StateObject(wrappedValue: dataController)
        _unlockManager = StateObject(wrappedValue: unlockManager)
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, dataController.container.viewContext)
                .environmentObject(dataController)
                .environmentObject(unlockManager)
                .environmentObject(actionService)
                .onReceive(
                    NotificationCenter.default.publisher(for: UIApplication.willResignActiveNotification),
                    perform: save
                ).preferredColorScheme(changeScheme())
        }
    }
    func save(_ note: Notification) {
        dataController.save()
    }

    func changeScheme() -> ColorScheme? {
        if scheme.hasPrefix("Dark") {
            return .dark
        } else if scheme.hasPrefix("Light") {
            return .light
        } else {
            return .none
        }
    }
}
