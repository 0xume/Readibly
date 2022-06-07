//
//  Settings.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/11/22.
//

import SwiftUI

struct Settings: View {
    static var tag: String? = "Settings"
    @State private var showUnlockView = false

    var body: some View {
        NavigationView {
            List {
                HStack {
                    Image("crown")
                        .resizable()
                        .frame(width: 70, height: 70)
                        .accessibilityElement(children: .ignore)
                    VStack(alignment: .leading) {
                        HStack {
                            Text("Readibly")
                            Text("Premium")
                                .bold()
                        } .font(.title2)

                        Text("Unlock new icons and iCloud")
                            .foregroundColor(.secondary)
                    }
                       .offset(y: 4)
                       .accessibilityElement(children: .combine)
                }.onTapGesture {
                    showUnlockView.toggle()
                }

            Text("")

                NavigationLink(destination: AboutView()) {
                    SettingsCellView(imageName: "info.circle", text: "About", color: .blue)
                }
                NavigationLink(destination: AppearanceView()) {
                    SettingsCellView(imageName: "textformat.alt", text: "Appearance", color: .orange)
                }
                NavigationLink(destination: AppIconView()) {
                    SettingsCellView(imageName: "photo.on.rectangle.angled", text: "App icon", color: .indigo)
                }
                NavigationLink(destination: CloudView()) {
                    SettingsCellView(imageName: "cloud", text: "iCloud", color: .cyan)
                }
                NavigationLink(destination: AwardView()) {
                    SettingsCellView(imageName: "target", text: "Awards", color: .red)
                }
            }
            .listStyle(.plain)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Settings ⚙️")
                        .font(Font.custom("AmericanTypewriter", size: 30))
                }
            }
            .sheet(isPresented: $showUnlockView) {
                UnlockView()
            }
        }
    }
}

struct Settings_Previews: PreviewProvider {
    static var previews: some View {
        Settings()
    }
}
