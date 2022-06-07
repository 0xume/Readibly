//
//  AppIconView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 3/15/22.
//

import SwiftUI

struct AppIconView: View {
    @EnvironmentObject var dataController: DataController
    @State private var showUnlockView = false

    let icons = ["spark", "love", "pile", "idea"]
    @State private var iconName = "icon-0"

    var body: some View {
        List {
            Section {
                ForEach(0..<2) { icon in
                        HStack(spacing: 20) {
                                Image(icons[icon])
                                    .resizable()
                                    .renderingMode(.original)
                                    .frame(width: 50, height: 50, alignment: .leading)
                                    .clipShape(RoundedRectangle(cornerRadius: 9))
                            Text(icons[icon].capitalized)
                                Spacer()
                            if iconName == "icon-\(icon)"{
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.blue)
                                    .font(.title2)
                            }
                        }.onTapGesture {
                            changeIcon(icon: icon)
                        }
                    }
            } header: {
                Text("Free icons")
            }
            Section {
                ForEach(2..<4) { icon in
                        HStack(spacing: 20) {
                            Image(icons[icon])
                                .resizable()
                                .renderingMode(.original)
                                .frame(width: 50, height: 50, alignment: .leading)
                                .clipShape(RoundedRectangle(cornerRadius: 9))

                            Text(icons[icon].capitalized)

                                Spacer()

                            if !dataController.fullVersionUnlocked {
                                Image(systemName: "lock.fill")
                            }

                            if iconName == "icon-\(icon)"{
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.blue)
                                    .font(.title2)
                            }

                        }.onTapGesture {
                            guard dataController.fullVersionUnlocked == true else {
                                showUnlockView = true
                                return
                            }

                            changeIcon(icon: icon)
                        }
                }.sheet(isPresented: $showUnlockView) {
                    UnlockView()
                }
            } header: {
                Text("Paid icons")
            }
        }
            .listStyle(.plain)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Icon 🌄")
                        .font(Font.custom("AmericanTypewriter", size: 30))
            }
        }
    }
    func changeIcon(icon: Int) {
        UIApplication.shared.setAlternateIconName("icon-\(icon)") { error in
            if let error = error {
                print(error.localizedDescription)
            } else {
                print("Success!")
                print(UIApplication.shared.alternateIconName!)
                withAnimation {
                    iconName = "icon-\(icon)"
                }
            }
        }
    }
}

struct AppIconView_Previews: PreviewProvider {
    static var previews: some View {
        AppIconView()
    }
}
