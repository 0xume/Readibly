//
//  AppearanceView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 3/15/22.
//

import SwiftUI

struct AppearanceView: View {
    var schemes = ["System mode", "Light mode", "Dark mode"]
    @EnvironmentObject var dataController: DataController
    @State private var showUnlockView = false

    @AppStorage("scheme") var scheme = "System mode"
    @AppStorage("showMore") var showMore = true

    var body: some View {
        List {
            Section {
                ForEach(schemes, id: \.self) { item in
                    HStack {
                        Text(item)
                        Spacer()

                        if !dataController.fullVersionUnlocked && schemes.firstIndex(of: item) != 0 {
                            Image(systemName: "lock.fill")
                        } else {
                            if scheme == item {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.blue)
                                    .font(.title2)
                            }
                        }
                    }
                        .onTapGesture {
                            if dataController.fullVersionUnlocked {
                                withAnimation {
                                    scheme = item
                                }
                            } else {
                                showUnlockView.toggle()
                        }
                    }
                }.sheet(isPresented: $showUnlockView) {
                    UnlockView()
                }
            } header: {
                Text("Modes")
            }

            Section {
                Toggle(isOn: $showMore) {
                    Text("Shrink description")
                }.accessibility(identifier: "testSwitch")
            } header: {
                Text("Books")
            }

        }
        .listStyle(.plain)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Appearance 🏜")
                    .font(Font.custom("AmericanTypewriter", size: 25))
            }
        }
    }
}

struct AppearanceView_Previews: PreviewProvider {
    static var previews: some View {
        AppearanceView()
    }
}
