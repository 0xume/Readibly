//
//  CloudView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 5/3/22.
//

import SwiftUI

struct CloudView: View {
    @EnvironmentObject var dataController: DataController
    @State private var icloud = false
    @State private var showUnlockManager = false

    var body: some View {
        Form {
            if dataController.fullVersionUnlocked {
                Section {
                    Toggle("iCloud sync", isOn: $icloud)
                } footer: {
                    Text("All data will not be shared with us. So, don't worry about it!")
                }
            } else {
                HStack {
                    Text("iCloud sync")

                    Spacer()

                    Image(systemName: "lock.fill")
                }.onTapGesture {
                    showUnlockManager.toggle()
                }
            }
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("iCloud 🌁")
                .font(Font.custom("AmericanTypewriter", size: 30))
            }
        }.onAppear {
            icloud = UserDefaults.standard.bool(forKey: "cloudSync")
        }
        .onDisappear {
            UserDefaults.standard.set(icloud, forKey: "cloudSync")
        }
        .sheet(isPresented: $showUnlockManager) {
            UnlockView()
        }
    }
}

struct CloudView_Previews: PreviewProvider {
    static var previews: some View {
        CloudView()
    }
}
